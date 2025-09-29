package net.bigpoint.cityrama.view.boosterpackstore.ui.components
{
   import net.bigpoint.cityrama.model.boosterpack.BoosterpackBookProxy;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackVo;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.skins.GridItemNormalSkin;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.skins.GridItemSkin;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.RichText;
   import spark.components.supportClasses.ButtonBase;
   
   public class GridItemComponent extends ButtonBase
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _skinParts = {
            "image":true,
            "infoIcon":false,
            "costGroup":false,
            "priceIcon":false,
            "iconDisplay":false,
            "itemLabel":false,
            "labelDisplay":false,
            "backgroundPrint":false,
            "newIcon":false
         };
      }
      
      private var _itemIndex:int;
      
      private var _data:BoosterpackVo;
      
      private var _showPrice:Boolean = true;
      
      private var _showInfoIcon:Boolean = true;
      
      private var _isDirty:Boolean;
      
      public var image:BriskImageDynaLib;
      
      public var backgroundPrint:BriskImageDynaLib;
      
      public var itemLabel:RichText;
      
      public var costGroup:Group;
      
      public var infoIcon:BriskImageDynaLib;
      
      public var priceIcon:BriskImageDynaLib;
      
      public var newIcon:BriskImageDynaLib;
      
      public function GridItemComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_ || Boolean(this))
            {
               setStyle("skinClass",GridItemSkin);
            }
         }
      }
      
      public function get itemIndex() : int
      {
         return this._itemIndex;
      }
      
      public function set data(param1:*) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._isDirty = true;
                  if(_loc2_)
                  {
                     this._data = param1 as BoosterpackVo;
                     if(!(_loc3_ && _loc3_))
                     {
                        if(this._data.type == BoosterpackBookProxy.SUBLEVEL_BOOSTER)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     setStyle("skinClass",GridItemNormalSkin);
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               invalidateProperties();
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc1_))
         {
            super.commitProperties();
            if(_loc2_ || Boolean(this))
            {
               if(this._isDirty)
               {
                  addr85:
                  if(_loc2_ || Boolean(this))
                  {
                     this._isDirty = false;
                     if(_loc2_)
                     {
                     }
                     addr201:
                     addr203:
                     §§push(this.priceIcon);
                     §§push("icon_");
                     if(_loc2_ || _loc3_)
                     {
                        §§push(§§pop() + this._data.defaultCostConfig.goodConfig.gfxId);
                        if(_loc2_)
                        {
                        }
                        addr221:
                        §§pop().dynaBmpSourceName = §§pop();
                     }
                     §§goto(addr221);
                     §§push(§§pop() + "_small");
                  }
                  §§push(this.backgroundPrint);
                  if(!_loc3_)
                  {
                     addr100:
                     if(this._data.type != BoosterpackBookProxy.SUBLEVEL_BOOSTER)
                     {
                        §§push("specialgood_cardBoard_small");
                     }
                     §§pop().dynaBmpSourceName = §§pop();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr115:
                        §§push(this.newIcon);
                        if(!_loc3_)
                        {
                           if(§§pop())
                           {
                              if(_loc3_ && _loc1_)
                              {
                              }
                           }
                           addr140:
                           this.itemLabel.text = LocaUtils.getThousendSeperatedNumber(Math.abs(this._data.defaultCostAmount));
                           if(_loc2_ || _loc3_)
                           {
                              addr157:
                              if(this._data.defaultCostConfig.goodConfig)
                              {
                                 if(_loc2_ || Boolean(this))
                                 {
                                 }
                              }
                           }
                           §§goto(addr201);
                        }
                        addr129:
                        §§pop().visible = this.newIcon.includeInLayout = false;
                        if(_loc2_)
                        {
                           §§goto(addr140);
                        }
                        §§goto(addr157);
                     }
                     §§goto(addr129);
                     §§push(this.newIcon);
                  }
                  §§push("sublevel_pack_small");
                  if(_loc3_)
                  {
                  }
                  §§goto(addr100);
               }
               §§goto(addr222);
            }
            §§push(this.priceIcon);
            if(!(_loc3_ && _loc3_))
            {
               §§push("gui_popups_boosterpackBook");
               if(!(_loc3_ && _loc3_))
               {
                  §§pop().dynaLibName = §§pop();
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr201);
                  }
                  addr222:
                  return;
               }
               §§goto(addr201);
            }
            §§goto(addr203);
         }
         §§push(this.image);
         if(_loc2_ || _loc3_)
         {
            §§push("gui_resources_icons");
            if(_loc2_ || _loc2_)
            {
               §§pop().dynaLibName = §§pop();
               if(_loc2_)
               {
                  §§push(this.image);
               }
               §§goto(addr201);
            }
            addr69:
            §§push(§§pop() + this._data.gfxId);
            if(_loc2_)
            {
               addr75:
               §§push(§§pop() + "_medium");
            }
            §§pop().dynaBmpSourceName = §§pop();
            if(_loc2_ || _loc1_)
            {
               §§goto(addr85);
            }
            §§goto(addr115);
         }
         §§push("ressource_");
         if(_loc2_)
         {
            §§goto(addr69);
         }
         §§goto(addr75);
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param2))
         {
            super.partAdded(param1,param2);
            if(!_loc4_)
            {
               if(param2 == this.costGroup)
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     this.costGroup.includeInLayout = this._showPrice;
                     if(_loc5_ || Boolean(this))
                     {
                        this.costGroup.visible = this._showPrice;
                        if(_loc5_ || Boolean(param2))
                        {
                        }
                     }
                     addr121:
                     this.newIcon.visible = this.newIcon.includeInLayout = false;
                  }
                  §§goto(addr132);
               }
            }
            if(param2 == this.infoIcon)
            {
               if(_loc5_ || Boolean(param2))
               {
               }
               addr100:
               this.infoIcon.visible = this._showInfoIcon;
               addr96:
               if(_loc5_ || Boolean(this))
               {
               }
               §§goto(addr121);
            }
            §§goto(addr115);
         }
         §§push(this.infoIcon);
         if(!_loc4_)
         {
            §§push(this._showInfoIcon);
            if(!_loc4_)
            {
               §§pop().includeInLayout = §§pop();
               if(_loc5_ || Boolean(param2))
               {
                  §§goto(addr96);
               }
               addr115:
               if(param2 == this.newIcon)
               {
                  if(_loc5_)
                  {
                     §§goto(addr121);
                  }
               }
               addr132:
               return;
            }
         }
         §§goto(addr100);
      }
      
      public function set itemIndex(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._itemIndex != param1)
            {
               if(!(_loc3_ && _loc2_))
               {
                  this._itemIndex = param1;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr40);
         }
         invalidateProperties();
         addr40:
      }
      
      public function get showPrice() : Boolean
      {
         return this._showPrice;
      }
      
      public function set showPrice(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._showPrice = param1;
            if(_loc3_)
            {
            }
            §§goto(addr27);
         }
         invalidateProperties();
         addr27:
      }
      
      public function get showInfoIcon() : Boolean
      {
         return this._showInfoIcon;
      }
      
      public function set showInfoIcon(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._showInfoIcon = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               invalidateProperties();
            }
         }
      }
      
      public function get imageBackground() : String
      {
         return "specialgood_cardBoard_small";
      }
   }
}

