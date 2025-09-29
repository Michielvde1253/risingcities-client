package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.Sprite;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ScheduledDropFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   import net.bigpoint.util.RisingBitmap;
   
   public class IconStateScheduledDropManager extends IconStateManager
   {
      private var _dropIcon:Sprite;
      
      private var _dropAvailable:Boolean;
      
      public function IconStateScheduledDropManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function prepareIconStateManager(param1:IIcondataVo, param2:Sprite, param3:SmartObjectContainer) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            _iconData = param1;
            if(_loc5_ || Boolean(param2))
            {
               _billboardObjectVo = param1 as BillboardObjectVo;
               if(_loc5_ || Boolean(param3))
               {
               }
            }
            _iconContainer = param2;
            if(_loc5_)
            {
               _smartObjectContainer = param3;
               if(_loc5_ || Boolean(param2))
               {
               }
               addr73:
               super.prepareIconStateManager(param1,param2,param3);
            }
            this._dropIcon = new Sprite();
            if(!_loc4_)
            {
               §§goto(addr73);
            }
         }
      }
      
      override public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§push(!useIcons());
            if(!_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     §§pop();
                     if(_loc3_)
                     {
                     }
                     addr36:
                     while(true)
                     {
                        if(!_iconContainer.numChildren)
                        {
                           if(!(_loc3_ && _loc2_))
                           {
                              return;
                           }
                           addr132:
                           §§goto(addr115);
                        }
                        addr124:
                        _iconContainer.removeChildAt(0);
                        if(!_loc2_)
                        {
                           addr90:
                           §§push(_billboardObjectVo.isConnectedToStreet);
                           if(!(_loc3_ && _loc3_))
                           {
                              addr100:
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    addr110:
                                    this._dropAvailable = true;
                                    if(!_loc3_)
                                    {
                                       §§goto(addr115);
                                    }
                                 }
                                 §§goto(addr129);
                              }
                           }
                           break;
                        }
                     }
                     if(!§§pop())
                     {
                        if(_loc2_)
                        {
                           addr129:
                           super.invalidateIconStateManager(param1);
                           addr115:
                           this.setIcon();
                           if(_loc2_ || _loc2_)
                           {
                           }
                           return;
                        }
                     }
                     §§goto(addr132);
                  }
               }
            }
            addr35:
            if(§§pop())
            {
               §§goto(addr36);
            }
            else
            {
               this._dropAvailable = false;
               if(_loc2_)
               {
                  §§push(_billboardObjectVo.isHarvestReady);
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr100);
                  }
                  §§pop();
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr90);
                  }
                  §§goto(addr110);
               }
            }
            §§goto(addr124);
         }
         §§goto(addr35);
         §§push(_billboardObjectVo.userInteractionLocked);
      }
      
      override protected function setIcon() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Sprite = null;
         if(!(_loc4_ && _loc3_))
         {
            clear(this._dropIcon);
            if(!_loc4_)
            {
               §§push(_billboardObjectVo.currentMode == "");
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§pop();
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           §§push(_billboardObjectVo.hideIconsForMoveMode);
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                        addr72:
                        super.setIcon();
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           addr81:
                           _iconContainer.visible = true;
                           if(_loc4_)
                           {
                           }
                        }
                        else
                        {
                           addr94:
                           super.checkConnected();
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        super.checkGroundRestrictions();
                        if(!_loc4_)
                        {
                           super.checkBlockedByGround();
                           if(_loc3_)
                           {
                              super.checkConnected();
                              if(_loc3_)
                              {
                                 §§goto(addr72);
                              }
                           }
                           §§goto(addr94);
                        }
                     }
                     §§goto(addr81);
                  }
                  else
                  {
                     §§push(this._dropAvailable);
                  }
                  addr210:
                  do
                  {
                     if(!_iconContainer.numChildren)
                     {
                        if(_loc3_)
                        {
                           if(_loc1_ != null)
                           {
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 addr232:
                                 _currentIcon = _loc1_;
                                 if(_loc3_)
                                 {
                                    _iconContainer.addChild(_loc1_);
                                    if(_loc3_ || Boolean(this))
                                    {
                                    }
                                    addr274:
                                    super.checkContainerPosition();
                                 }
                              }
                              if(!_billboardObjectVo.userInteractionLocked)
                              {
                                 if(!_loc4_)
                                 {
                                    _iconContainer.mouseEnabled = true;
                                    if(_loc3_ || Boolean(_loc2_))
                                    {
                                       break;
                                    }
                                 }
                              }
                              break;
                           }
                           super.setIcon();
                           if(!_loc4_)
                           {
                              §§goto(addr274);
                           }
                        }
                        §§goto(addr276);
                     }
                     _iconContainer.removeChildAt(0);
                  }
                  while(!_loc4_);
                  
                  §§goto(addr274);
                  addr217:
               }
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr94);
                  }
               }
               §§goto(addr210);
            }
            var _loc2_:* = (_billboardObjectVo as ScheduledDropFieldObjectVo).tagType;
            if(!_loc4_)
            {
               §§push(ServerTagConstants.CHRISTMAS_TREE);
               if(_loc3_)
               {
                  §§push(_loc2_);
                  if(!_loc4_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr197);
                     }
                     else
                     {
                        §§push(ServerTagConstants.CLIENT_OLYMPIC_STADIUM);
                     }
                     §§goto(addr184);
                  }
                  §§goto(addr183);
               }
               addr183:
               if(§§pop() === §§pop())
               {
                  addr184:
                  §§push(1);
                  if(_loc4_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr197);
               }
               else
               {
                  §§push(2);
               }
               addr197:
               switch(§§pop())
               {
                  case 0:
                     this._dropIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"TownHallHarvestReady",true));
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        addr206:
                        _loc1_ = this._dropIcon;
                        §§goto(addr210);
                     }
                     §§goto(addr217);
                  case 1:
                     this._dropIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"OlympicIcon",true));
                     if(!_loc3_)
                     {
                        addr152:
                     }
                     §§goto(addr206);
                  default:
                     this._dropIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"TownHallHarvestReady",true));
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        §§goto(addr152);
                     }
                     §§goto(addr232);
               }
               addr276:
               return;
               §§push(_loc2_);
            }
            §§push(0);
            if(_loc3_)
            {
            }
            §§goto(addr197);
         }
      }
   }
}

