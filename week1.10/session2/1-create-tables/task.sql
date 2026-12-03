PRAGMA foreign_keys = ON;

CREATE TABLE loyalty_accounts(


);

CREATE TABLE rewards(
    reward_id       INTEGER PRIMARY KEY,
    name            TEXT NOT NULL,
    points_cost     INTEGER NOT NULL,
    tier_required   TEXT NOT NULL DEFAULT 'bronze'
                    CHECK (tier_required IN ('bronze','silver', 'gold'),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id))
);

CREATE TABLE reward_transactions(
    PRIMARY KEY (order_id, reward_id),
    FOREIGN KEY (order_id,reward_id),
    FOREIGN KEY (reward_id) REFERENCES rewards(reward_id)),
    FOREIGN KEY (order_id) REFERENCES orders(order_id))
                         
);