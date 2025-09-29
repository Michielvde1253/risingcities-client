package net.bigpoint.cityrama.model.player
{
   public class BuyProcedureVo
   {
      private var _energyCost:Number;
      
      private var _realCurrencyCost:Number;
      
      private var _ingameCurrencyCost:Number;
      
      public function BuyProcedureVo(param1:Number, param2:Number, param3:Number)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(param2))
         {
            super();
            if(!(_loc5_ && Boolean(param2)))
            {
               this._energyCost = param1;
               if(_loc5_ && Boolean(param2))
               {
               }
               addr63:
               this._ingameCurrencyCost = param3;
            }
            this._realCurrencyCost = param2;
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr63);
            }
         }
      }
      
      public function get realCurrencyCost() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this._realCurrencyCost);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     return 0;
                  }
               }
            }
            §§goto(addr44);
         }
         addr44:
         this._realCurrencyCost;
         return §§pop();
      }
      
      public function get ingameCurrencyCost() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            §§push(this._ingameCurrencyCost);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               §§push(this._ingameCurrencyCost);
            }
            return §§pop();
         }
         return 0;
      }
      
      public function get energyCost() : Number
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._energyCost);
            if(!(_loc1_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               §§push(this._energyCost);
            }
            return §§pop();
         }
         return 0;
      }
   }
}

