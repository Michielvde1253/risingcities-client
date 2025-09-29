package net.bigpoint.cityrama.view.friendBook.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.friends.vo.CenterItemFriendDataVo;
   import net.bigpoint.cityrama.model.friends.vo.FriendVo;
   import net.bigpoint.cityrama.model.level.vo.MixedItemTypesVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicPlusButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.friendBook.ui.skins.LargeDetailFriendComponentNormalOwnSkin;
   import net.bigpoint.cityrama.view.friendBook.ui.skins.LargeDetailFriendComponentNormalSkin;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class LargeDetailFriendComponent extends SkinnableComponent
   {
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         _skinParts = {
            "image":true,
            "sizeLabel":false,
            "bottomStickerComponent":false,
            "checkmark":false,
            "friendLevelStarComponent":false,
            "itemLabel":false,
            "buyButton":false,
            "backgroundPrint":false
         };
      }
      
      private var _itemIndex:int;
      
      private var _data:Object;
      
      private var _showBottomSticker:Boolean = true;
      
      private var _showBuyButton:Boolean = false;
      
      private var _buttonInfos:CenterItemFriendDataVo;
      
      public var image:BriskImageDynaLib;
      
      public var backgroundPrint:BriskImageDynaLib;
      
      public var bottomStickerComponent:Group;
      
      public var itemLabel:LocaLabel;
      
      public var sizeLabel:LocaLabel;
      
      public var buyButton:DynamicPlusButton;
      
      public var checkmark:BriskImageDynaLib;
      
      public var friendLevelStarComponent:FriendLevelStarComponent;
      
      public function LargeDetailFriendComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public function get itemIndex() : int
      {
         return this._itemIndex;
      }
      
      public function set data(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FriendVo = null;
         if(_loc4_ || Boolean(this))
         {
            this._data = param1;
            if(_loc4_)
            {
               if(this._data is FriendVo)
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               addr94:
               invalidateProperties();
            }
            return;
         }
         _loc2_ = this._data as FriendVo;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_.isMe)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr89:
            }
            else
            {
               setStyle("skinClass",LargeDetailFriendComponentNormalSkin);
            }
            §§goto(addr94);
         }
         setStyle("skinClass",LargeDetailFriendComponentNormalOwnSkin);
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr89);
         }
         §§goto(addr94);
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:FriendVo = null;
         if(_loc3_ || _loc3_)
         {
            super.commitProperties();
            if(_loc3_ || Boolean(this))
            {
               if(this._data)
               {
                  if(_loc3_)
                  {
                     if(this._data is FriendVo)
                     {
                     }
                  }
               }
               §§goto(addr101);
            }
         }
         _loc1_ = this._data as FriendVo;
         if(_loc3_)
         {
            this.itemLabel.text = _loc1_.name;
            if(_loc3_)
            {
               §§push(this.friendLevelStarComponent);
               if(!(_loc2_ && _loc3_))
               {
                  §§pop().levelLabel.text = String(_loc1_.lvl);
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr96:
               §§pop().toolTip = LocaUtils.getString("rcl.tooltips.friendlist","rcl.tooltips.friendlist.level");
            }
            §§goto(addr96);
            §§push(this.friendLevelStarComponent);
         }
         addr101:
      }
      
      public function set itemIndex(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(this._itemIndex != param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr48:
               invalidateProperties();
            }
            §§goto(addr50);
         }
         this._itemIndex = param1;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr48);
         }
         addr50:
      }
      
      override protected function partAdded(param1:String, param2:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            super.partAdded(param1,param2);
            if(_loc4_ || _loc3_)
            {
               if(param2 == this.image)
               {
                  §§goto(addr227);
               }
               if(param2 == this.sizeLabel)
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this._data)
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                           §§push(this._data is BlueprintVo);
                           if(!(_loc3_ && Boolean(param2)))
                           {
                              if(§§pop())
                              {
                                 if(_loc4_ || Boolean(param2))
                                 {
                                    §§push(this.sizeLabel);
                                    if(!_loc3_)
                                    {
                                       §§push((this._data as BlueprintVo).configObj.sizeX);
                                       if(!(_loc3_ && _loc3_))
                                       {
                                          §§push("x");
                                          if(!_loc3_)
                                          {
                                             §§push(§§pop() + §§pop());
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§push((this._data as BlueprintVo).configObj.sizeY);
                                                if(_loc4_)
                                                {
                                                   §§push(§§pop() + §§pop());
                                                   if(_loc4_ || _loc3_)
                                                   {
                                                      §§pop().text = §§pop();
                                                      if(_loc3_)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr261);
                                                }
                                                else
                                                {
                                                   §§goto(addr226);
                                                }
                                             }
                                          }
                                       }
                                    }
                                    §§goto(addr227);
                                    if(!(_loc3_ && Boolean(param1)))
                                    {
                                       addr226:
                                       §§push(§§pop() + (this._data as MixedItemTypesVo).configItem.sizeY);
                                    }
                                    §§pop().text = §§pop();
                                    if(!_loc3_)
                                    {
                                       addr230:
                                       §§goto(addr368);
                                    }
                                    else
                                    {
                                       addr261:
                                    }
                                    §§goto(addr368);
                                 }
                                 else
                                 {
                                    addr237:
                                    §§push(this.showBottomSticker);
                                    if(_loc4_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc4_)
                                          {
                                             this.bottomStickerComponent.includeInLayout = true;
                                             if(!(_loc3_ && Boolean(param2)))
                                             {
                                                this.bottomStickerComponent.visible = true;
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                             §§goto(addr261);
                                          }
                                          else
                                          {
                                             §§goto(addr301);
                                          }
                                       }
                                       else
                                       {
                                          this.bottomStickerComponent.includeInLayout = false;
                                          if(_loc3_ && Boolean(this))
                                          {
                                             §§goto(addr291);
                                          }
                                          §§goto(addr361);
                                       }
                                       §§goto(addr291);
                                    }
                                    §§goto(addr366);
                                 }
                              }
                              else
                              {
                                 §§push(this._data is MixedItemTypesVo);
                                 if(_loc4_ || _loc3_)
                                 {
                                 }
                              }
                              §§goto(addr288);
                           }
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                                 §§goto(addr188);
                              }
                           }
                        }
                     }
                     §§goto(addr188);
                  }
                  §§goto(addr336);
               }
               else if(param2 == this.bottomStickerComponent)
               {
                  if(_loc4_)
                  {
                     §§goto(addr237);
                  }
                  §§goto(addr291);
               }
               else if(param2 == this.buyButton)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr286);
                  }
                  §§goto(addr291);
               }
               §§goto(addr368);
            }
            this.bottomStickerComponent.visible = false;
            if(_loc4_)
            {
               §§goto(addr261);
            }
            else
            {
               §§goto(addr321);
            }
            return;
         }
         §§goto(addr288);
         §§push(this.buyButton);
      }
      
      private function onButtonClick(param1:MouseEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Event = null;
         if(_loc3_)
         {
            if(this._buttonInfos != null)
            {
               if(_loc4_)
               {
               }
            }
            else
            {
               dispatchEvent(new Event("buyPermission"));
            }
            §§goto(addr61);
         }
         _loc2_ = new Event(this._buttonInfos.buttonEventString);
         if(!(_loc4_ && Boolean(param1)))
         {
            dispatchEvent(_loc2_);
         }
         addr61:
      }
      
      public function get showBottomSticker() : Boolean
      {
         return this._showBottomSticker;
      }
      
      public function set showBottomSticker(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._showBottomSticker = param1;
            if(_loc2_)
            {
            }
            §§goto(addr23);
         }
         invalidateProperties();
         addr23:
      }
      
      public function get showBuyButton() : Boolean
      {
         return this._showBuyButton;
      }
      
      public function set showBuyButton(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._showBuyButton = param1;
            if(!_loc3_)
            {
               invalidateProperties();
            }
         }
      }
      
      public function set buttonInfos(param1:CenterItemFriendDataVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._buttonInfos = param1;
         }
      }
      
      public function get data() : Object
      {
         return this._data;
      }
   }
}

