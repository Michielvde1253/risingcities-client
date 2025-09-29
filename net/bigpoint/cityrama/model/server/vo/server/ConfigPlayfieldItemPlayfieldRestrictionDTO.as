package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigPlayfieldItemPlayfieldRestrictionDTO
   {
      private var _configPlayfieldId:Number;
      
      public function ConfigPlayfieldItemPlayfieldRestrictionDTO(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super();
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr28);
         }
         this._configPlayfieldId = param1.cpi;
         addr28:
      }
      
      public function get configPlayfieldId() : Number
      {
         return this._configPlayfieldId;
      }
   }
}

