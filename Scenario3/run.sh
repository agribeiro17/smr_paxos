#!/bin/bash

# Ensure the script is executable: chmod +x run_paxos.sh

# Start Acceptors
python3 SMR_Paxos.py acceptor 5001 6000 6001 &
python3 SMR_Paxos.py acceptor 5002 6000 6001 &
# python3 SMR_Paxos.py acceptor 5003 6000 6001 &
# python3 SMR_Paxos.py acceptor 5004 6000 6001 &
# python3 SMR_Paxos.py acceptor 5005 6000 6001 &

# Start Proposers
python3 SMR_Paxos.py proposer 5000 5001 5002 1 &   # First proposer

#sleep 0.1
python3 SMR_Paxos.py proposer 5006 5001 5002 2 &  # Second proposer starts with a higher proposal number

#python3 SMR_Paxos.py proposer 5003 5004 5005 &

# Start Learners
python3 SMR_Paxos.py learner 6000 &
python3 SMR_Paxos.py learner 6001 &
#python3 SMR_Paxos.py learner 6001 5001 5002 5004 &

# Wait for processes to finish (optional, or remove to let them run in the background)
#wait
