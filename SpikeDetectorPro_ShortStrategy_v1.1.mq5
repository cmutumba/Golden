// SpikeDetectorPro_ShortStrategy_v1.1.mq5
// Short-selling trading strategy

// Strategy: Enter on red candles during EXPANSION + WAIT, exit on green spikes
// Date: 2026-04-14

input double risk = 0.01; // Risk per trade
input int expected_profit = 10; // Expected profit in points

int OnInit() {
    Print("SpikeDetectorPro Short Strategy Initialized");
    return INIT_SUCCEEDED;
}

void OnTick() {
    double current_price = Close[0];

    // Check for red candle (candle closed lower than opened)
    if (Close[1] < Open[1]) {  
        // Check for market conditions: EXPANSION + WAIT
        if (IsExpanding() && IsWaiting()) {
            // Place a short trade
            double lot_size = CalculateLotSize(risk);
            OrderSend(Symbol(), OP_SELL, lot_size, current_price, 2, 0, 0, "Short Entry", 0, 0, clrRed);
        }
    }

    // Check for exit condition: Green spikes
    if (Close[1] > Open[1]) {
        // Exit short position
        CloseShortPosition();
    }
}

double CalculateLotSize(double risk) {
    // Calculate lot size based on risk
    return risk; // Placeholder for example
}

void CloseShortPosition() {
    // Logic to close short position
    for (int i = OrdersTotal() - 1; i >= 0; i--) {
        if (OrderSelect(i, SELECT_BY_POS) && OrderType() == OP_SELL) {
            OrderClose(OrderTicket(), OrderLots(), Bid, 2, clrRed);
        }
    }
}

bool IsExpanding() {
    // Placeholder for checking market expansion
    return true; // Assuming expansion for the example
}

bool IsWaiting() {
   // Placeholder for checking waiting condition
   return true; // Assuming waiting for the example
}