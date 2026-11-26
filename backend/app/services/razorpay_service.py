
import razorpay

from app.config import get_settings


class RazorpayService:
    def __init__(self):
        settings = get_settings()

        if not settings.razorpay_key_id or not settings.razorpay_key_secret:
            raise ValueError("Razorpay API credentials are not configured")

        self.key_id = settings.razorpay_key_id

        self.client = razorpay.Client(
            auth=(
                settings.razorpay_key_id,
                settings.razorpay_key_secret,
            )
        )

    def create_order(
        self,
        amount: int,
        currency: str = "INR",
        receipt: str | None = None,
    ) -> dict:
        if amount <= 0:
            raise ValueError("Payment amount must be greater than zero")

        order_data = {
            "amount": amount,
            "currency": currency,
        }

        if receipt:
            order_data["receipt"] = receipt

        try:
            order = self.client.order.create(data=order_data)
            return order

        except Exception as error:
            raise RuntimeError(
                f"Failed to create Razorpay order: {error}"
            ) from error
