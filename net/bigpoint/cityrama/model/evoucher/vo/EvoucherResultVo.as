package net.bigpoint.cityrama.model.evoucher.vo
{
   public class EvoucherResultVo
   {
      private var _success:Boolean;
      
      private var _localisedMessage:String;
      
      private var _paymentURL:String;
      
      public function EvoucherResultVo(param1:Object)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super();
            if(_loc3_)
            {
               this._success = param1.success;
               if(_loc2_ && _loc2_)
               {
               }
               addr44:
               this._paymentURL = param1.paymentURL;
            }
            this._localisedMessage = param1.message;
            if(_loc3_)
            {
               §§goto(addr44);
            }
         }
      }
      
      public function get localisedMessage() : String
      {
         return this._localisedMessage;
      }
   }
}

