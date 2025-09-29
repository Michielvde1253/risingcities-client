package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.Sprite;
   import net.bigpoint.cityrama.model.field.vo.AcademyFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   import net.bigpoint.util.RisingBitmap;
   
   public class IconStateAcademyManager extends IconStateManager
   {
      private var _educationIcon:Sprite;
      
      private var _educationIsDone:Boolean;
      
      private var _educationIsIdle:Boolean;
      
      public function IconStateAcademyManager()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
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
            if(!(_loc4_ && Boolean(this)))
            {
               _billboardObjectVo = param1 as BillboardObjectVo;
               if(!(_loc4_ && Boolean(param3)))
               {
                  _iconContainer = param2;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  §§goto(addr83);
               }
               _smartObjectContainer = param3;
               if(!_loc4_)
               {
                  this._educationIcon = new Sprite();
                  if(_loc5_ || Boolean(param3))
                  {
                  }
                  §§goto(addr83);
               }
            }
         }
         super.prepareIconStateManager(param1,param2,param3);
         addr83:
      }
      
      override public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            §§push(!useIcons());
            if(!_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc3_)
                  {
                  }
               }
               addr41:
               if(!§§pop())
               {
                  var _loc2_:Boolean;
                  this._educationIsIdle = _loc2_ = false;
                  this._educationIsDone = _loc2_;
                  if(_loc4_ || _loc2_)
                  {
                     §§push((_billboardObjectVo as AcademyFieldObjectVo).educationIsDone);
                     if(!(_loc3_ && param1))
                     {
                        §§push(§§pop());
                        if(_loc4_)
                        {
                           §§push(§§pop());
                           if(_loc4_)
                           {
                              if(§§pop())
                              {
                                 if(!(_loc3_ && param1))
                                 {
                                    §§pop();
                                    if(_loc4_)
                                    {
                                       §§push(!_billboardObjectVo.isUnderConstruction());
                                       if(_loc3_)
                                       {
                                       }
                                       addr147:
                                       if(§§pop())
                                       {
                                          if(_loc4_)
                                          {
                                             this._educationIsDone = true;
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                addr160:
                                                this.setIcon();
                                                if(_loc4_)
                                                {
                                                   addr249:
                                                   §§push(this._educationIsDone);
                                                   if(!(_loc3_ && param1))
                                                   {
                                                      §§push(!§§pop());
                                                      if(_loc4_)
                                                      {
                                                      }
                                                      addr289:
                                                      §§push(!§§pop());
                                                   }
                                                   §§push(§§pop());
                                                }
                                             }
                                             else
                                             {
                                                addr245:
                                                this.setIcon();
                                                if(_loc4_)
                                                {
                                                   §§goto(addr249);
                                                }
                                             }
                                             addr293:
                                             super.invalidateIconStateManager(param1);
                                             §§goto(addr296);
                                          }
                                       }
                                       else
                                       {
                                          §§push((_billboardObjectVo as AcademyFieldObjectVo).educationIsIdle);
                                          if(_loc3_ && param1)
                                          {
                                          }
                                          addr179:
                                          §§push(§§pop());
                                          if(!(_loc3_ && param1))
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc4_)
                                                {
                                                   addr190:
                                                   §§pop();
                                                   if(!_loc3_)
                                                   {
                                                      §§push(!_billboardObjectVo.isUnderConstruction());
                                                      if(_loc4_ || _loc2_)
                                                      {
                                                      }
                                                      §§goto(addr289);
                                                   }
                                                }
                                                §§goto(addr249);
                                             }
                                             §§push(§§pop());
                                             if(_loc4_)
                                             {
                                             }
                                          }
                                       }
                                       if(§§pop())
                                       {
                                          if(!(_loc3_ && param1))
                                          {
                                             §§goto(addr277);
                                          }
                                          §§goto(addr289);
                                       }
                                    }
                                    addr130:
                                    §§push(_billboardObjectVo.isConnectedToStreet);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§goto(addr147);
                                    }
                                    §§goto(addr179);
                                 }
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                    §§goto(addr179);
                                 }
                                 §§goto(addr190);
                              }
                              §§push(§§pop());
                              if(_loc4_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                    }
                                    §§goto(addr277);
                                 }
                                 §§goto(addr147);
                              }
                           }
                           if(§§pop())
                           {
                              if(_loc4_ || param1)
                              {
                                 §§pop();
                                 if(_loc4_ || Boolean(this))
                                 {
                                    addr222:
                                    §§push(_billboardObjectVo.isConnectedToStreet);
                                    if(_loc4_ || param1)
                                    {
                                    }
                                    §§goto(addr249);
                                 }
                                 §§goto(addr245);
                              }
                              addr277:
                              §§pop();
                              if(_loc4_)
                              {
                              }
                              addr296:
                              return;
                           }
                           if(§§pop())
                           {
                              if(_loc4_)
                              {
                              }
                           }
                           §§goto(addr249);
                        }
                        §§pop();
                        if(!(_loc3_ && param1))
                        {
                           §§goto(addr130);
                        }
                        §§goto(addr222);
                     }
                     addr290:
                     if(§§pop())
                     {
                        if(!_loc3_)
                        {
                           §§goto(addr293);
                        }
                     }
                     §§goto(addr293);
                  }
                  this._educationIsIdle = true;
                  if(!(_loc3_ && param1))
                  {
                     §§goto(addr245);
                  }
               }
               §§push(this._educationIsIdle);
               if(_loc4_ || param1)
               {
                  §§goto(addr289);
               }
               §§goto(addr290);
            }
            §§pop();
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr41);
               §§push(_billboardObjectVo.userInteractionLocked);
            }
         }
         do
         {
            if(!_iconContainer.numChildren)
            {
               if(_loc4_)
               {
                  return;
               }
               break;
            }
            _iconContainer.removeChildAt(0);
         }
         while(!(_loc3_ && _loc2_));
         
         §§goto(addr160);
      }
      
      override protected function setIcon() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Sprite = null;
         if(!_loc3_)
         {
            clear(this._educationIcon);
            if(_loc2_ || _loc2_)
            {
               §§push(_billboardObjectVo.currentMode == "");
               if(_loc2_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        if(_loc2_)
                        {
                           §§push(_billboardObjectVo.hideIconsForMoveMode);
                           if(_loc3_)
                           {
                           }
                        }
                        addr64:
                        super.checkBlockedByGround();
                        if(_loc2_)
                        {
                           addr68:
                           super.checkConnected();
                           if(_loc2_ || _loc3_)
                           {
                              super.setIcon();
                              if(!_loc3_)
                              {
                                 _iconContainer.visible = true;
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                    return;
                                 }
                                 addr99:
                                 §§push(this._educationIsDone);
                                 if(_loc2_)
                                 {
                                 }
                              }
                              addr118:
                              this._educationIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"education_finished",true));
                              if(!_loc3_)
                              {
                                 _loc1_ = this._educationIcon;
                              }
                              addr157:
                              do
                              {
                                 if(_iconContainer.numChildren)
                                 {
                                    continue;
                                 }
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    if(_loc1_ != null)
                                    {
                                       if(!_loc3_)
                                       {
                                          _currentIcon = _loc1_;
                                          if(_loc2_ || _loc3_)
                                          {
                                             _iconContainer.addChild(_loc1_);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                break;
                                             }
                                             addr211:
                                             _iconContainer.mouseEnabled = true;
                                             if(_loc3_)
                                             {
                                             }
                                             addr221:
                                             super.checkContainerPosition();
                                          }
                                       }
                                       break;
                                    }
                                    super.setIcon();
                                    if(!_loc3_)
                                    {
                                       §§goto(addr221);
                                    }
                                    return;
                                 }
                                 §§goto(addr221);
                              }
                              while(_iconContainer.removeChildAt(0), !_loc3_);
                              
                              if(!_billboardObjectVo.userInteractionLocked)
                              {
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr211);
                              }
                              §§goto(addr216);
                           }
                        }
                        addr153:
                        _loc1_ = this._educationIcon;
                        §§goto(addr157);
                     }
                     addr136:
                     if(§§pop())
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr153);
                     }
                     §§goto(addr157);
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr68);
                  }
                  §§goto(addr99);
               }
               if(§§pop())
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     §§goto(addr118);
                  }
                  §§goto(addr153);
               }
               else
               {
                  §§goto(addr136);
                  §§push(this._educationIsIdle);
               }
               §§goto(addr118);
            }
            this._educationIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"education_idle",true));
            §§goto(addr153);
         }
         super.checkGroundRestrictions();
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr64);
         }
         §§goto(addr68);
      }
   }
}

