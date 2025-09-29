package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigPaymentPackUpsellingDTO
   {
      private var _id:int;
      
      private var _category:String;
      
      private var _key:String;
      
      private var _gfxId:int;
      
      private var _localeId:String;
      
      public function ConfigPaymentPackUpsellingDTO(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super();
            if(!(_loc3_ && _loc3_))
            {
               this._id = param1.id;
               if(_loc3_)
               {
               }
               addr67:
               this._localeId = param1.fl;
               §§goto(addr71);
            }
         }
         this._category = param1.c;
         if(_loc2_)
         {
            this._key = param1.k;
            if(_loc3_)
            {
            }
            addr71:
            return;
         }
         this._gfxId = param1.gf;
         if(_loc2_ || Boolean(param1))
         {
         }
         §§goto(addr67);
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get category() : String
      {
         return this._category;
      }
      
      public function get key() : String
      {
         return this._key;
      }
      
      public function get gfxId() : int
      {
         return this._gfxId;
      }
      
      public function get localeId() : String
      {
         return this._localeId;
      }
   }
}

