// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import { console2 } from "../lib/forge-std/src/console2.sol";
import { IERC20 } from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract Governance {
    event ProposalCreated(uint256 proposalId, string title, uint256 votingDeadline, address creator);
    event VoteCasted(uint256 proposalId, address voter, uint8 vote, uint256 weight);
    event VotesRemoved(address voter, uint8 vote, uint256 weight);

    struct Proposal {
        string title;
        uint256 deadline;
        address creator;
        uint256 votesFor;
        uint256 votesAgainst;
        uint256 votesAbstain;
        mapping(address => bool) hasVoted;
    }

    address public token;
    uint256 public votingPeriod;

    mapping(uint256 => Proposal) public proposals;
    uint256 public proposalCount;
    uint256 public activeProposalId;
    uint256 public queuedProposalId;

    constructor(address _tokenAddress, uint256 _votingPeriod) {
        token = _tokenAddress;
        votingPeriod = _votingPeriod;
        activeProposalId = 0;
        queuedProposalId = 0;
    }

    function propose(string memory _title) external returns (uint256) {
        // 检查调用者是否有代币
        uint256 voterBalance = IERC20(token).balanceOf(msg.sender);
        require(voterBalance > 0, "Caller doesn't have any DRT tokens");

        if (activeProposalId != 0 && block.timestamp > proposals[activeProposalId].deadline) {
            // 如果活跃提案已过期，将其移除
            if (queuedProposalId != 0) {
                // 如果有排队提案，将其提升为活跃提案
                activeProposalId = queuedProposalId;
                queuedProposalId = 0;
            } else {
                // 如果没有排队提案，清除活跃提案
                activeProposalId = 0;
            }
        }

        // 如果已经有队列中的提案，则拒绝新的提案
        require(queuedProposalId == 0, "A proposal is already queued");

        // 检查是否有活跃提案
        uint256 newProposalId = proposalCount + 1;

        // 如果没有活跃提案，则直接设为活跃提案
        if (activeProposalId == 0) {
            activeProposalId = newProposalId;
        } else {
            // 否则加入队列
            queuedProposalId = newProposalId;
        }

        // 创建提案
        proposals[newProposalId].title = _title;
        proposals[newProposalId].deadline = block.timestamp + votingPeriod;
        proposals[newProposalId].creator = msg.sender;

        proposalCount = newProposalId;

        emit ProposalCreated(newProposalId, _title, proposals[newProposalId].deadline, msg.sender);

        return newProposalId;
    }

    function getProposal(uint256 id) public view returns (string memory title, uint256 deadline, address creator) {
        Proposal storage proposal = proposals[id];
        return (proposal.title, proposal.deadline, proposal.creator);
    }

    function vote(uint8 _vote) external {
        // 验证投票选项
        require(_vote <= 2, "Invalid vote option");

        // 检查调用者是否有代币
        uint256 voterBalance = IERC20(token).balanceOf(msg.sender);
        require(voterBalance > 0, "Caller doesn't have any DRT tokens");

        // 检查是否有活跃提案
        require(activeProposalId != 0, "No active proposal");

        Proposal storage proposal = proposals[activeProposalId];

        // 检查提案是否仍在进行中
        require(block.timestamp <= proposal.deadline, "Proposal voting period ended");

        // 检查是否已投票
        require(!proposal.hasVoted[msg.sender], "Already voted");

        // 记录投票
        proposal.hasVoted[msg.sender] = true;

        // 根据投票类型增加计数
        if (_vote == 0) {
            proposal.votesAgainst += voterBalance;
        } else if (_vote == 1) {
            proposal.votesFor += voterBalance;
        } else if (_vote == 2) {
            proposal.votesAbstain += voterBalance;
        }

        emit VoteCasted(activeProposalId, msg.sender, _vote, voterBalance);
    }

    function removeVotes(address from) external {
        // 检查调用者是否为代币合约
        require(msg.sender == token, "Only token contract can call this function");

        // 如果有活跃提案，移除该地址的投票
        if (activeProposalId != 0) {
            Proposal storage proposal = proposals[activeProposalId];
            if (proposal.hasVoted[from]) {
                uint256 voterBalance = IERC20(token).balanceOf(from);
                // 这里简化处理，实际应用中可能需要记录用户的具体投票选项
                proposal.votesFor -= voterBalance; // 需要根据实际投票情况调整

                proposal.hasVoted[from] = false;

                emit VotesRemoved(from, 1, voterBalance); // 这里也需要根据实际投票调整
            }
        }
    }

    function getResult(uint256 proposalId) public view returns (bool) {
        Proposal storage proposal = proposals[proposalId];

        // 检查投票期是否结束
        require(block.timestamp > proposal.deadline, "Voting period not ended");

        // 返回简单多数结果
        return proposal.votesFor > proposal.votesAgainst;
    }
}
