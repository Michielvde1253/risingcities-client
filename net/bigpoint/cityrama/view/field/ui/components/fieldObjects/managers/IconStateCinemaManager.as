package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.Sprite;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.CinemaFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   import net.bigpoint.util.RisingBitmap;
   
   public class IconStateCinemaManager extends IconStateManager
   {
      private var _cinemaIcon:Sprite;
      
      private var _videoAvailable:Boolean;
      
      public function IconStateCinemaManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function prepareIconStateManager(param1:IIcondataVo, param2:Sprite, param3:SmartObjectContainer) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(param2))
         {
            _iconData = param1;
            if(!_loc4_)
            {
               _billboardObjectVo = param1 as BillboardObjectVo;
               if(!(_loc4_ && Boolean(param1)))
               {
                  _iconContainer = param2;
                  if(_loc4_)
                  {
                  }
                  addr73:
                  super.prepareIconStateManager(param1,param2,param3);
               }
            }
            §§goto(addr78);
         }
         _smartObjectContainer = param3;
         if(_loc5_ || Boolean(param1))
         {
            this._cinemaIcon = new Sprite();
            if(_loc4_)
            {
            }
            addr78:
            return;
         }
         §§goto(addr73);
      }
      
      override public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            §§push(!useIcons());
            if(!(_loc2_ && _loc2_))
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     §§pop();
                     if(_loc3_ || _loc2_)
                     {
                     }
                     addr47:
                     do
                     {
                        if(_iconContainer.numChildren)
                        {
                           continue;
                        }
                        if(!_loc2_)
                        {
                           return;
                        }
                        addr62:
                        this._videoAvailable = false;
                        if(!_loc2_)
                        {
                           §§push((_billboardObjectVo as CinemaFieldObjectVo).videoAvailable);
                           if(_loc3_ || Boolean(this))
                           {
                              §§push(§§pop());
                              if(_loc2_ && Boolean(this))
                              {
                              }
                              addr189:
                              if(!§§pop())
                              {
                                 if(_loc3_)
                                 {
                                    super.invalidateIconStateManager(param1);
                                 }
                              }
                              §§goto(addr195);
                           }
                           §§push(§§pop());
                           if(_loc3_ || _loc2_)
                           {
                              if(§§pop())
                              {
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§pop();
                                    if(_loc3_ || param1)
                                    {
                                    }
                                    §§goto(addr178);
                                 }
                                 §§goto(addr189);
                              }
                              addr122:
                              §§push(§§pop());
                           }
                           if(§§pop())
                           {
                              if(_loc3_ || _loc3_)
                              {
                                 §§pop();
                                 if(!(_loc2_ && _loc3_))
                                 {
                                    break;
                                 }
                                 addr161:
                                 this._videoAvailable = true;
                                 if(!(_loc2_ && param1))
                                 {
                                    §§goto(addr178);
                                 }
                                 §§goto(addr189);
                              }
                           }
                           addr149:
                           if(§§pop())
                           {
                              if(!_loc2_)
                              {
                                 checkActivateReady();
                                 if(_loc2_ && param1)
                                 {
                                 }
                                 addr178:
                                 this.setIcon();
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    addr187:
                                    §§push(this._videoAvailable);
                                 }
                                 addr195:
                                 return;
                              }
                              §§goto(addr161);
                           }
                           §§goto(addr187);
                        }
                        §§push(_billboardObjectVo.isConnectedToStreet);
                        if(_loc3_)
                        {
                           §§goto(addr122);
                        }
                        §§goto(addr189);
                     }
                     while(_iconContainer.removeChildAt(0), _loc3_);
                     
                     §§push(!_billboardObjectVo.isReadyToInaugurate);
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr149);
                     }
                     §§goto(addr189);
                  }
               }
            }
            addr46:
            if(§§pop())
            {
               §§goto(addr47);
            }
            §§goto(addr62);
         }
         §§goto(addr46);
         §§push(_billboardObjectVo.userInteractionLocked);
      }
      
      override protected function setIcon() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Sprite = null;
         if(_loc3_ || Boolean(_loc1_))
         {
            clear(this._cinemaIcon);
            if(!_loc2_)
            {
               §§push(_billboardObjectVo.currentMode == "");
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(this))
                     {
                        §§pop();
                        if(!_loc2_)
                        {
                           §§push(_billboardObjectVo.hideIconsForMoveMode);
                           if(_loc2_)
                           {
                           }
                        }
                        addr83:
                        super.setIcon();
                        if(_loc3_ || _loc2_)
                        {
                           return;
                        }
                        addr107:
                        §§push(this._videoAvailable);
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr107);
               }
               if(§§pop())
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     this._cinemaIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"CinemaIcon",true));
                  }
                  addr126:
                  _loc1_ = this._cinemaIcon;
               }
               do
               {
                  if(!_iconContainer.numChildren)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        if(_loc1_ != null)
                        {
                           if(_loc2_ && _loc3_)
                           {
                           }
                           addr184:
                           _iconContainer.mouseEnabled = true;
                           if(_loc3_ || Boolean(this))
                           {
                              addr204:
                              super.checkContainerPosition();
                              addr194:
                           }
                        }
                        else
                        {
                           super.setIcon();
                           if(!(_loc2_ && _loc2_))
                           {
                              §§goto(addr204);
                           }
                        }
                        §§goto(addr206);
                     }
                     _currentIcon = _loc1_;
                     if(!_loc2_)
                     {
                        _iconContainer.addChild(_loc1_);
                        if(!(_loc2_ && _loc3_))
                        {
                           break;
                        }
                        §§goto(addr204);
                     }
                     break;
                  }
                  _iconContainer.removeChildAt(0);
               }
               while(!_loc2_);
               
               if(!_billboardObjectVo.userInteractionLocked)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr184);
                  }
                  addr206:
                  return;
               }
               §§goto(addr194);
            }
            addr70:
            super.checkBlockedByGround();
            if(_loc3_)
            {
               addr74:
               super.checkConnected();
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr126);
            }
            §§goto(addr83);
         }
         super.checkGroundRestrictions();
         if(_loc3_)
         {
            §§goto(addr70);
         }
         §§goto(addr74);
      }
   }
}

