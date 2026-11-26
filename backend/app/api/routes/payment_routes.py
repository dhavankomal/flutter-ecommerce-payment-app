
from fastapi import APIRouter, HTTPException
from pydantic import BaseModel, Field

from app.services.razorpay_service import RazorpayService


router = APIRouter(
    prefix="/api/payments",
    tags=["Payments"],
)


class CreateOrderRequest(BaseModel):
    amount: int = Field(gt=0, description="Amount in paise")
    currency: str = "INR"
    receipt: str | None = None


@router.post("/create-order")
def create_order(request: CreateOrderRequest):
    try:
        razorpay_service = RazorpayService()

        order = razorpay_service.create_order(
            amount=request.amount,
            currency=request.currency,
            receipt=request.receipt,
        )

        return {
            "success": True,
            "message": "Razorpay order created successfully",
            "data": {
                "order_id": order["id"],
                "amount": order["amount"],
                "currency": order["currency"],
                "key_id": razorpay_service.key_id,
            },
        }

    except ValueError as error:
        raise HTTPException(
            status_code=400,
            detail=str(error),
        ) from error

    except RuntimeError as error:
        raise HTTPException(
            status_code=502,
            detail=str(error),
        ) from error
