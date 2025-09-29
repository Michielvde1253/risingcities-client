package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.Sprite;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.CitySquareFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   import net.bigpoint.util.RisingBitmap;
   
   public class IconStateCitySquareManager extends IconStateManager
   {
      private var _citySquareIcon:Sprite;
      
      private var _hasState:Boolean;
      
      public function IconStateCitySquareManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      override public function prepareIconStateManager(param1:IIcondataVo, param2:Sprite, param3:SmartObjectContainer) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param2)))
         {
            _iconData = param1;
            if(_loc4_ || Boolean(param1))
            {
               _billboardObjectVo = param1 as BillboardObjectVo;
               if(_loc4_ || Boolean(param1))
               {
               }
               §§goto(addr82);
            }
            _iconContainer = param2;
            if(_loc5_ && Boolean(param2))
            {
            }
            addr77:
            super.prepareIconStateManager(param1,param2,param3);
            §§goto(addr82);
         }
         _smartObjectContainer = param3;
         if(!_loc5_)
         {
            this._citySquareIcon = new Sprite();
            if(_loc5_)
            {
            }
            addr82:
            return;
         }
         §§goto(addr77);
      }
      
      override public function invalidateIconStateManager(param1:Boolean = false) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(!useIcons());
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr41);
            }
            §§pop();
            if(_loc3_ || Boolean(this))
            {
               addr41:
               if(!§§pop())
               {
                  this._hasState = false;
                  if(_loc3_ || _loc2_)
                  {
                     addr79:
                     if(this.citySquareFieldObjectVo.currentEventState != CitySquareFieldObjectVo.NONE)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           this._hasState = true;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                        this.setIcon();
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                     if(!this._hasState)
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           super.invalidateIconStateManager(param1);
                        }
                     }
                  }
               }
               return;
               §§push(_billboardObjectVo.userInteractionLocked);
            }
         }
         do
         {
            if(_iconContainer.numChildren)
            {
               continue;
            }
            if(_loc3_)
            {
               return;
            }
            §§goto(addr79);
         }
         while(_iconContainer.removeChildAt(0), _loc3_);
         
         §§goto(addr79);
      }
      
      override protected function setIcon() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:Sprite = null;
         if(_loc3_)
         {
            clear(this._citySquareIcon);
            if(_loc3_ || _loc3_)
            {
               §§push(_billboardObjectVo.currentMode == "");
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(!(_loc4_ && _loc3_))
                     {
                        §§pop();
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(_billboardObjectVo.hideIconsForMoveMode);
                           if(_loc4_)
                           {
                           }
                        }
                        var _loc2_:* = this.citySquareFieldObjectVo.currentEventState;
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(CitySquareFieldObjectVo.AVAILIBLE);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(_loc2_);
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§push(0);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(CitySquareFieldObjectVo.EXPIRED);
                                    if(!_loc4_)
                                    {
                                       §§push(_loc2_);
                                       if(!_loc4_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!_loc3_)
                                             {
                                                addr257:
                                                §§push(2);
                                                if(_loc4_ && _loc3_)
                                                {
                                                   addr278:
                                                }
                                             }
                                             addr265:
                                          }
                                          else
                                          {
                                             §§push(CitySquareFieldObjectVo.RUNNING);
                                             if(_loc4_)
                                             {
                                             }
                                             addr268:
                                             §§push(_loc2_);
                                          }
                                       }
                                       addr269:
                                       if(§§pop() === §§pop())
                                       {
                                          addr270:
                                          §§push(3);
                                          if(_loc3_ || Boolean(_loc2_))
                                          {
                                             §§goto(addr278);
                                          }
                                       }
                                       else
                                       {
                                          §§push(4);
                                       }
                                    }
                                 }
                                 §§goto(addr283);
                              }
                              addr249:
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_ || Boolean(_loc2_))
                                 {
                                    §§goto(addr257);
                                 }
                                 §§goto(addr283);
                              }
                              else
                              {
                                 §§goto(addr268);
                                 §§push(CitySquareFieldObjectVo.FINISHED);
                              }
                              §§goto(addr270);
                           }
                           §§push(_loc2_);
                           if(_loc3_)
                           {
                              §§goto(addr249);
                           }
                           §§goto(addr269);
                        }
                        addr111:
                        §§push(1);
                        if(!(_loc3_ || Boolean(this)))
                        {
                           §§goto(addr265);
                        }
                        addr283:
                        loop1:
                        switch(§§pop())
                        {
                           case 0:
                              this._citySquareIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"CitySquareIconEventAvailible",true));
                              if(_loc3_)
                              {
                                 addr287:
                                 _loc1_ = this._citySquareIcon;
                                 addr291:
                                 do
                                 {
                                    if(_iconContainer.numChildren)
                                    {
                                       continue;
                                    }
                                    if(!_loc4_)
                                    {
                                       addr308:
                                       if(_loc1_ != null)
                                       {
                                          if(_loc3_)
                                          {
                                             _currentIcon = _loc1_;
                                             if(!_loc4_)
                                             {
                                                _iconContainer.addChild(_loc1_);
                                                if(!(_loc4_ && _loc3_))
                                                {
                                                   if(!_billboardObjectVo.userInteractionLocked)
                                                   {
                                                      if(_loc3_ || Boolean(_loc2_))
                                                      {
                                                         break;
                                                      }
                                                      break loop1;
                                                   }
                                                }
                                                break;
                                             }
                                          }
                                          break;
                                       }
                                       super.setIcon();
                                       if(_loc3_)
                                       {
                                       }
                                       break loop1;
                                    }
                                 }
                                 while(_iconContainer.removeChildAt(0), !(_loc4_ && Boolean(_loc1_)));
                                 
                                 _iconContainer.mouseEnabled = true;
                                 if(!_loc4_)
                                 {
                                    §§goto(addr350);
                                 }
                                 break;
                                 addr303:
                              }
                              super.checkContainerPosition();
                              break;
                           case 1:
                              this._citySquareIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"CitySquareIconEventExpired",true));
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§goto(addr287);
                              }
                              §§goto(addr308);
                           case 2:
                              this._citySquareIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"CitySquareIconEventRunning",true));
                              if(_loc3_ || Boolean(this))
                              {
                              }
                              §§goto(addr287);
                           case 3:
                              this._citySquareIcon.addChild(new RisingBitmap(LIB_FILE,LIB_DEFINITION,"CitySquareIconEventFinished",true));
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 §§goto(addr287);
                              }
                              §§goto(addr303);
                           default:
                              §§goto(addr287);
                        }
                        return;
                        addr111:
                     }
                     addr101:
                     if(§§pop())
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           addr109:
                           super.checkConnected();
                        }
                        §§goto(addr111);
                     }
                     §§goto(addr291);
                  }
               }
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     super.checkGroundRestrictions();
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr109);
                  }
                  addr82:
                  super.setIcon();
                  if(_loc3_)
                  {
                     _iconContainer.visible = true;
                     if(_loc3_)
                     {
                        §§goto(addr91);
                     }
                     else
                     {
                        §§goto(addr111);
                     }
                  }
                  §§goto(addr287);
               }
               §§goto(addr101);
               §§push(this._hasState);
            }
            super.checkBlockedByGround();
            if(_loc3_)
            {
            }
            addr91:
            return;
         }
         super.checkConnected();
         if(!_loc4_)
         {
            §§goto(addr82);
         }
         §§goto(addr109);
      }
      
      private function get citySquareFieldObjectVo() : CitySquareFieldObjectVo
      {
         return _billboardObjectVo as CitySquareFieldObjectVo;
      }
   }
}

