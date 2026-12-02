package repository

import (
	"context"
	"testing"
)

func TestDeductStockRejectsNonPositiveAmount(t *testing.T) {
	repo := NewInventoryRepository(nil)
	for _, amount := range []int{0, -1, -100} {
		if got, err := repo.DeductStock(context.Background(), "product", amount); err == nil || got != nil {
			t.Fatalf("amount %d: got %+v, err %v; want rejection", amount, got, err)
		}
	}
}
