package net.bigpoint.cityrama.view.schoolBook
{
   public class CharacteristicsEntryVo
   {
      private var _localeId:String;
      
      private var _amountSum:Number;
      
      private var _gender:String;
      
      public function CharacteristicsEntryVo(param1:String, param2:Number, param3:String)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param1)))
         {
            super();
            if(_loc4_ || Boolean(param2))
            {
               this._localeId = param1;
               if(_loc5_ && Boolean(this))
               {
               }
               §§goto(addr66);
            }
            §§goto(addr63);
         }
         this._amountSum = param2;
         if(_loc4_ || Boolean(param3))
         {
            addr63:
            this._gender = param3;
            §§goto(addr66);
         }
         addr66:
      }
      
      public function get localeId() : String
      {
         return this._localeId;
      }
      
      public function get amountSum() : Number
      {
         return this._amountSum;
      }
      
      public function set amountSum(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._amountSum = param1;
         }
      }
      
      public function get gender() : String
      {
         return this._gender;
      }
   }
}

