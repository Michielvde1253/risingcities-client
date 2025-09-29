package net.bigpoint.cityrama.model.improvement.vo
{
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   
   public class ImprovementStoreListVo
   {
      private var _currencyType:String = "CURR_REAL";
      
      private var _price:Number = 0;
      
      private var _improvementPack:ImprovementBoosterpackVo;
      
      public function ImprovementStoreListVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      public function set currencyType(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._currencyType = param1;
         }
      }
      
      public function set improvementPack(param1:ImprovementBoosterpackVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._improvementPack = param1;
         }
      }
      
      public function set price(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._price = param1;
         }
      }
      
      public function get configId() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._improvementPack);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop() != null)
               {
                  if(!_loc2_)
                  {
                     §§push(this._improvementPack);
                  }
               }
            }
            return §§pop().config.id;
         }
         return NaN;
      }
      
      public function get price() : Number
      {
         return Math.abs(this._price);
      }
      
      public function get improvementPack() : ImprovementBoosterpackVo
      {
         return this._improvementPack;
      }
      
      public function get backgroundGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this._currencyType == ServerResConst.RESOURCE_REALCURRENCY)
            {
               if(_loc1_ || _loc1_)
               {
                  return new BriskDynaVo("gui_popups_paperPopup","improvement_shop_item_background_small_yellow");
               }
            }
         }
         return new BriskDynaVo("gui_popups_paperPopup","improvement_shop_item_background_small_blue");
      }
      
      public function get miniIconGfx() : BriskDynaVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = this._currencyType;
         if(!(_loc2_ && _loc2_))
         {
            §§push(ServerResConst.RESOURCE_REALCURRENCY);
            if(_loc3_ || Boolean(_loc1_))
            {
               §§push(_loc1_);
               if(_loc3_ || _loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(0);
                        if(!(_loc3_ || _loc2_))
                        {
                           addr103:
                        }
                     }
                     addr108:
                     switch(§§pop())
                     {
                        case 0:
                           return new BriskDynaVo("gui_popups_paperPopup","improvement_shop_mm");
                        case 1:
                           return new BriskDynaVo("gui_popups_paperPopup","improvement_shop_cc");
                        default:
                           return null;
                     }
                  }
                  else
                  {
                     §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                  }
               }
               addr94:
               if(§§pop() !== §§pop())
               {
                  §§push(2);
               }
               §§goto(addr108);
            }
            §§goto(addr94);
            §§push(_loc1_);
         }
         §§push(1);
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr103);
         }
         §§goto(addr108);
      }
      
      public function get itemGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(§§findproperty(BriskDynaVo));
         §§push("gui_popups_improvementStore");
         §§push("improvementPack_");
         if(_loc2_)
         {
            §§push(§§pop() + this._improvementPack.gfxId);
            if(_loc2_ || _loc1_)
            {
            }
            §§goto(addr39);
         }
         addr39:
         §§pop() + "_small";
         return new §§pop().BriskDynaVo(§§pop(),§§pop());
      }
      
      public function get showSparkle() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this._currencyType == ServerResConst.RESOURCE_REALCURRENCY)
            {
               if(_loc2_)
               {
                  §§push(true);
                  if(_loc2_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr28);
            }
         }
         addr28:
         false;
         return §§pop();
      }
      
      public function get priceText() : String
      {
         return LocaUtils.getThousendSeperatedNumber(this.price);
      }
   }
}

