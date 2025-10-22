#!/bin/bash

# Ensure the script is executable: chmod +x run_paxos.sh

# Start Acceptors
python3 SMR_Paxos.py acceptor 5001 6000 6001 &
python3 SMR_Paxos.py faulty_acceptor_at_accept 5002 6000 6001 &
python3 SMR_Paxos.py faulty_acceptor_at_promise 5003 6000 6001 &
python3 SMR_Paxos.py faulty_acceptor_at_promise 5004 6000 6001 &
python3 SMR_Paxos.py faulty_acceptor_at_accept 5005 6000 6001 &

# Start Proposers
python3 SMR_Paxos.py proposer 5000 5001 5002 5003 5004 5005 &
#python3 SMR_Paxos.py proposer 5003 5004 5005 &

# Start Learners
python3 SMR_Paxos.py learner 6000 &
python3 SMR_Paxos.py learner 6001 &
#python3 SMR_Paxos.py learner 6001 5001 5002 5004 &

# Wait for processes to finish (optional, or remove to let them run in the background)
#wait
