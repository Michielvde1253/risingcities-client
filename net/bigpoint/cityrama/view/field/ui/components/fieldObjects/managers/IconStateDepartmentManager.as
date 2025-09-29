package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.Sprite;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.InfrastructureBuildingFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   import net.bigpoint.util.RisingBitmap;
   
   public class IconStateDepartmentManager extends IconStateManager
   {
      private var _levelUpIcon:Sprite;
      
      private var _profLevelUp:Boolean;
      
      public function IconStateDepartmentManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override public function prepareIconStateManager(param1:IIcondataVo, param2:Sprite, param3:SmartObjectContainer) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(param3))
         {
            _iconData = param1;
            if(_loc4_)
            {
               _billboardObjectVo = param1 as BillboardObjectVo;
               if(_loc4_ || Boolean(param1))
               {
               }
               addr61:
               _smartObjectContainer = param3;
               if(!_loc5_)
               {
                  this._levelUpIcon = new Sprite();
                  if(_loc5_)
                  {
                  }
               }
               super.prepareIconStateManager(param1,param2,param3);
            }
            return;
         }
         _iconContainer = param2;
         if(_loc5_ && Boolean(this))
         {
         }
         §§goto(addr61);
      }
      
      override public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            §§push(!useIcons());
            if(_loc2_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc3_)
                  {
                  }
               }
               addr45:
               if(!§§pop())
               {
                  this._profLevelUp = false;
                  if(!(_loc3_ && _loc2_))
                  {
                     addr76:
                     §§push((_billboardObjectVo as InfrastructureBuildingFieldObjectVo).professionalCanLevelUp);
                     if(_loc2_ || _loc3_)
                     {
                        §§push(§§pop());
                        if(!_loc3_)
                        {
                           §§push(§§pop());
                           if(!_loc3_)
                           {
                              if(§§pop())
                              {
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr169);
                              }
                              addr121:
                              §§push(§§pop());
                           }
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                              }
                              §§goto(addr169);
                           }
                           addr138:
                           if(§§pop())
                           {
                              if(!(_loc3_ && _loc2_))
                              {
                                 this._profLevelUp = true;
                                 if(_loc2_ || _loc3_)
                                 {
                                 }
                                 §§goto(addr169);
                              }
                              addr163:
                              this.setIcon();
                              if(_loc3_)
                              {
                              }
                              §§goto(addr169);
                           }
                           addr169:
                           if(!§§pop())
                           {
                              if(_loc3_)
                              {
                              }
                           }
                           return;
                           §§push(this._profLevelUp);
                        }
                        §§pop();
                        if(_loc2_ || _loc2_)
                        {
                           §§push(!_billboardObjectVo.isUnderConstruction());
                           if(!(_loc3_ && _loc3_))
                           {
                              §§goto(addr121);
                           }
                           §§goto(addr169);
                        }
                     }
                     §§pop();
                     if(_loc2_)
                     {
                        §§push(_billboardObjectVo.isConnectedToStreet);
                        if(_loc2_ || Boolean(this))
                        {
                           §§goto(addr138);
                        }
                        §§goto(addr169);
                     }
                     §§goto(addr163);
                  }
               }
               super.invalidateIconStateManager(param1);
               §§goto(addr169);
            }
            §§pop();
            if(_loc2_ || _loc2_)
            {
               §§goto(addr45);
               §§push(_billboardObjectVo.userInteractionLocked);
            }
         }
         while(true)
         {
            if(!_iconContainer.numChildren)
            {
               if(_loc2_)
               {
                  return;
               }
               break;
            }
            _iconContainer.removeChildAt(0);
            if(_loc2_)
            {
               continue;
            }
            §§goto(addr76);
         }
         §§goto(addr163);
      }
      
      override protected function setIcon() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Sprite = null;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            clear(this._levelUpIcon);
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(_billboardObjectVo.currentMode == "");
               if(_loc3_ || _loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§pop();
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           §§push(_billboardObjectVo.hideIconsForMoveMode);
                           if(_loc2_)
                           {
                           }
                        }
                        addr79:
                        super.checkConnected();
                        if(_loc3_ || _loc2_)
                        {
                           addr95:
                           super.setIcon();
                           if(!_loc2_)
                           {
                              return;
                           }
                        }
                        addr112:
                        this._levelUpIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"professional_levelup",true));
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr95);
                  }
                  else
                  {
                     §§push(this._profLevelUp);
                  }
                  §§goto(addr125);
               }
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§goto(addr112);
                  }
               }
               §§goto(addr125);
            }
            _loc1_ = this._levelUpIcon;
            addr125:
            do
            {
               if(_iconContainer.numChildren)
               {
                  continue;
               }
               if(!_loc2_)
               {
                  if(_loc1_ != null)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        break;
                     }
                     addr179:
                     _iconContainer.mouseEnabled = true;
                     if(!_loc2_)
                     {
                        addr184:
                     }
                  }
                  else
                  {
                     super.setIcon();
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr196);
               }
               super.checkContainerPosition();
               §§goto(addr196);
            }
            while(_iconContainer.removeChildAt(0), _loc3_);
            
            _currentIcon = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               _iconContainer.addChild(_loc1_);
               if(!_loc2_)
               {
                  if(!_billboardObjectVo.userInteractionLocked)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr179);
                     }
                     §§goto(addr194);
                  }
               }
               §§goto(addr184);
            }
            addr196:
            return;
         }
         super.checkGroundRestrictions();
         if(_loc3_)
         {
            super.checkBlockedByGround();
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr79);
         }
         §§goto(addr95);
      }
   }
}

