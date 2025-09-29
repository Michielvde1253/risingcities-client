package net.bigpoint.cityrama.model.server.vo.server
{
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   
   public class InventoryItemBagDTO
   {
      private var _type:String;
      
      private var _configId:Number;
      
      private var _slots:int;
      
      private var _items:Vector.<InventoryItemDTO>;
      
      public function InventoryItemBagDTO(param1:Object)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Object = null;
         if(_loc5_ || Boolean(param1))
         {
            super();
            if(_loc5_)
            {
               this._type = param1.t;
               if(_loc5_ || Boolean(param1))
               {
                  this._configId = param1.c;
                  if(_loc5_)
                  {
                  }
                  addr57:
                  this._items = new Vector.<InventoryItemDTO>();
                  if(_loc5_ || Boolean(param1))
                  {
                  }
               }
               for each(_loc2_ in param1.i)
               {
                  if(_loc5_)
                  {
                     this._items.push(ConfigFactory.buildInventoryItemDTO(_loc2_));
                  }
               }
               addr105:
               return;
               addr73:
            }
            this._slots = param1.s;
            if(!_loc6_)
            {
               §§goto(addr57);
            }
            §§goto(addr73);
         }
         if(param1.i)
         {
            §§goto(addr73);
         }
         §§goto(addr105);
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function get configId() : Number
      {
         return this._configId;
      }
      
      public function get slots() : int
      {
         return this._slots;
      }
      
      public function get items() : Vector.<InventoryItemDTO>
      {
         return this._items;
      }
      
      public function set slots(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._slots = param1;
         }
      }
   }
}

