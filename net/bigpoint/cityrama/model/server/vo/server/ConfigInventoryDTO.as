package net.bigpoint.cityrama.model.server.vo.server
{
   import flash.utils.Dictionary;
   
   public class ConfigInventoryDTO
   {
      private var _id:Number;
      
      private var _configInventoryBags:Dictionary;
      
      public function ConfigInventoryDTO(param1:Object)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Object = null;
         if(!_loc6_)
         {
            super();
            if(_loc6_)
            {
            }
            §§goto(addr40);
         }
         this._id = param1.id;
         if(!(_loc6_ && Boolean(_loc2_)))
         {
            addr40:
            this._configInventoryBags = new Dictionary();
            if(_loc5_)
            {
               addr46:
               if(!param1.b)
               {
               }
               §§goto(addr83);
            }
            for each(_loc2_ in param1.b)
            {
               if(!_loc6_)
               {
                  this._configInventoryBags[_loc2_.id] = new ConfigInventoryBagDTO(_loc2_);
               }
            }
            addr83:
            return;
         }
         §§goto(addr46);
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function get configInventoryBags() : Dictionary
      {
         return this._configInventoryBags;
      }
   }
}

