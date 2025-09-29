package net.bigpoint.cityrama.view.field.ui.components.fieldObjects.managers
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.constants.EmergencyConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.field.vo.BillboardObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ProductionFieldObjectVo;
   import net.bigpoint.cityrama.model.field.vo.ScheduledDropFieldObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.SmartObjectContainer;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IAnimationSlotManager;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   
   public class AnimationSlotManager implements IAnimationSlotManager
   {
      protected var _billboardObjectVo:BillboardObjectVo;
      
      protected var _billboardContainer:SmartObjectContainer;
      
      protected var _targetContainer:Sprite;
      
      protected var _assetsLoaded:Boolean;
      
      protected var _loaderInstance:FileRuntimeLoadServiceDynamic;
      
      public function AnimationSlotManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!_loc2_)
            {
               this._loaderInstance = FileRuntimeLoadServiceDynamic.getInstance();
            }
         }
      }
      
      public function prepareAnimationSlotManager(param1:BillboardObjectVo, param2:SmartObjectContainer, param3:*) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param1)))
         {
            this._billboardObjectVo = param1;
            if(!(_loc5_ && param3))
            {
               this._billboardContainer = param2;
               if(_loc4_ || Boolean(param2))
               {
                  this._targetContainer = param3 as Sprite;
                  if(_loc5_ && Boolean(param1))
                  {
                  }
               }
               this._billboardContainer.addEventListener(SmartObjectContainer.INVALIDATED,this.changeContainerHeight);
               if(!(_loc5_ && Boolean(param2)))
               {
                  this.loadIconAssets();
               }
            }
         }
      }
      
      private function changeContainerHeight(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.checkContainerPosition();
         }
      }
      
      protected function loadIconAssets() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:Array = ["gui_production_animation"];
         var _loc2_:String = "preloadDoneNotification_GuiProductionAnimation";
         if(_loc4_ || Boolean(_loc2_))
         {
            §§push(this._loaderInstance);
            if(_loc4_ || Boolean(_loc2_))
            {
               if(!§§pop().libAllReadyLoaded("gui_production_animation"))
               {
                  if(_loc4_)
                  {
                     §§push(this._loaderInstance);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr81);
                  }
                  addr65:
                  §§push(this._loaderInstance);
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr81);
               }
               else
               {
                  §§push(this._loaderInstance);
               }
               §§goto(addr95);
            }
            §§push(_loc2_);
            if(!_loc3_)
            {
               §§pop().addEventListener(§§pop(),this.assetsLoaded);
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr65);
               }
               §§goto(addr100);
            }
            addr95:
            §§pop().removeEventListener(_loc2_,this.assetsLoaded);
            if(!_loc3_)
            {
               addr100:
               this._assetsLoaded = true;
            }
            §§goto(addr81);
         }
         addr81:
         §§pop().checkSWFArrayLoaded(_loc1_,_loc2_);
         if(_loc4_ || Boolean(_loc1_))
         {
         }
      }
      
      protected function checkContainerPosition() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:* = NaN;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            §§push(this._billboardObjectVo);
            if(_loc5_ || Boolean(this))
            {
               §§push(§§pop().isInBaseMode);
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  if(§§pop())
                  {
                     if(_loc5_ || Boolean(this))
                     {
                        this._targetContainer.x = this._billboardObjectVo.baseIconOffset.x + this._targetContainer.width / 2;
                        if(_loc5_)
                        {
                           this._targetContainer.y = this._billboardObjectVo.baseIconOffset.y;
                           if(!_loc4_)
                           {
                              addr212:
                              §§push(this._targetContainer.x == this._targetContainer.width / 2);
                              if(_loc5_)
                              {
                              }
                              addr227:
                              §§pop();
                              if(_loc4_ && Boolean(this))
                              {
                              }
                              §§goto(addr340);
                           }
                        }
                        addr235:
                        §§push(this._targetContainer.y == 0);
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           addr247:
                           if(§§pop())
                           {
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 addr256:
                                 §§push(36);
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                    _loc1_ = §§pop();
                                    if(_loc4_)
                                    {
                                    }
                                    addr281:
                                    §§push(this._billboardObjectVo);
                                    if(_loc4_)
                                    {
                                    }
                                    addr294:
                                    §§push(§§pop() * _loc1_);
                                    if(!(_loc4_ && Boolean(_loc1_)))
                                    {
                                       §§push(§§pop());
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    _loc2_ = §§pop();
                                    if(_loc5_ || Boolean(_loc1_))
                                    {
                                       addr314:
                                       §§push(this._billboardContainer.height - _loc2_);
                                       if(_loc5_)
                                       {
                                          §§push(-§§pop());
                                          if(_loc5_)
                                          {
                                          }
                                          addr325:
                                          _loc3_ = §§pop();
                                          if(!(_loc4_ && Boolean(_loc3_)))
                                          {
                                             addr340:
                                             this._targetContainer.x = 0;
                                             if(_loc5_)
                                             {
                                                addr346:
                                                this._targetContainer.y = _loc3_ - 60;
                                                if(!_loc4_)
                                                {
                                                   addr354:
                                                   this._targetContainer.y += 10;
                                                }
                                             }
                                             return;
                                          }
                                       }
                                    }
                                    §§goto(addr346);
                                 }
                                 §§goto(addr325);
                                 §§push(§§pop());
                              }
                           }
                           §§goto(addr354);
                        }
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                              §§goto(addr281);
                           }
                           §§goto(addr314);
                        }
                        else
                        {
                           §§push(this._billboardObjectVo);
                        }
                     }
                  }
                  else
                  {
                     §§push(this._billboardObjectVo);
                     if(!(_loc4_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop().currentBuildAsset);
                        if(_loc5_ || Boolean(_loc3_))
                        {
                           §§push(1);
                           if(_loc5_ || Boolean(_loc1_))
                           {
                              if(§§pop() == §§pop())
                              {
                                 if(_loc5_)
                                 {
                                    this._targetContainer.x = this._billboardObjectVo.placementIconOffset.x + this._targetContainer.width / 2;
                                    if(!_loc4_)
                                    {
                                       this._targetContainer.y = this._billboardObjectVo.placementIconOffset.y;
                                       if(_loc4_)
                                       {
                                          addr182:
                                       }
                                       §§goto(addr212);
                                    }
                                    else
                                    {
                                       addr203:
                                       this._targetContainer.y = this._billboardObjectVo.iconOffset.y;
                                       if(_loc5_)
                                       {
                                          §§goto(addr212);
                                       }
                                    }
                                    §§goto(addr235);
                                 }
                                 §§goto(addr314);
                              }
                              else
                              {
                                 §§push(this._billboardObjectVo);
                                 if(!_loc4_)
                                 {
                                    §§push(§§pop().currentBuildAsset);
                                    if(_loc4_ && Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr256);
                                 }
                              }
                           }
                           addr143:
                           if(§§pop() == §§pop())
                           {
                              if(!_loc4_)
                              {
                                 this._targetContainer.x = this._billboardObjectVo.constructionIconOffset.x + this._targetContainer.width / 2;
                                 if(_loc5_)
                                 {
                                    this._targetContainer.y = this._billboardObjectVo.constructionIconOffset.y;
                                    if(_loc5_ || Boolean(_loc1_))
                                    {
                                       §§goto(addr182);
                                    }
                                 }
                                 else
                                 {
                                    §§goto(addr203);
                                 }
                                 §§goto(addr235);
                              }
                              §§goto(addr212);
                           }
                           else
                           {
                              this._targetContainer.x = this._billboardObjectVo.iconOffset.x + this._targetContainer.width / 2;
                              if(_loc5_ || Boolean(_loc3_))
                              {
                                 §§goto(addr203);
                              }
                           }
                           §§goto(addr354);
                        }
                        §§goto(addr143);
                        §§push(2);
                     }
                  }
                  §§goto(addr294);
                  §§push(§§pop().configPlayfieldItemVo.sizeX);
               }
               if(§§pop())
               {
                  if(_loc5_)
                  {
                     §§goto(addr227);
                  }
               }
               §§goto(addr247);
            }
            addr291:
            §§goto(addr281);
            §§push(§§pop().configPlayfieldItemVo.sizeY);
         }
         §§push(this._billboardObjectVo);
         if(!_loc4_)
         {
            §§goto(addr235);
            §§push(§§pop().configPlayfieldItemVo.sizeX > this._billboardObjectVo.configPlayfieldItemVo.sizeY);
         }
         §§goto(addr291);
      }
      
      protected function assetsLoaded(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._assetsLoaded = true;
            if(!(_loc2_ && Boolean(param1)))
            {
               this.invalidateAnimationSlotManager();
            }
         }
      }
      
      public function invalidateAnimationSlotManager() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:ProductionFieldObjectVo = null;
         if(_loc3_ || Boolean(this))
         {
            §§push(this._assetsLoaded);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(_loc4_)
                  {
                  }
                  addr44:
                  _loc1_ = this._billboardObjectVo as ProductionFieldObjectVo;
                  addr42:
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§push(_loc1_.playProductionAinimation);
                     if(!(_loc4_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop());
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           §§push(§§pop());
                           if(_loc3_ || Boolean(_loc2_))
                           {
                              if(§§pop())
                              {
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§pop();
                                    if(_loc3_)
                                    {
                                       §§push(_loc1_.playEventAnimation);
                                       if(!_loc4_)
                                       {
                                          §§push(!§§pop());
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                    }
                                    addr135:
                                    if(_loc1_.produceAbleGoods[0].groupType)
                                    {
                                       var _loc2_:* = _loc1_.produceAbleGoods[0].groupType;
                                       if(!_loc4_)
                                       {
                                          §§push(ServerTagConstants.GOOD_CONSTRUCTION);
                                          if(_loc3_ || Boolean(this))
                                          {
                                             if(§§pop() === _loc2_)
                                             {
                                                if(_loc3_)
                                                {
                                                }
                                                addr231:
                                                switch(§§pop())
                                                {
                                                   case 0:
                                                      this.addAnimation(this.animationForConstructionGood);
                                                      if(_loc3_)
                                                      {
                                                         _loc1_.playProductionAinimation = false;
                                                         if(_loc3_ || Boolean(_loc1_))
                                                         {
                                                            return;
                                                         }
                                                         addr294:
                                                         _loc1_.playEventAnimation = false;
                                                         if(_loc4_ && Boolean(_loc1_))
                                                         {
                                                            break;
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr289:
                                                         _loc1_.playProductionAinimation = false;
                                                         if(_loc3_)
                                                         {
                                                            §§goto(addr294);
                                                         }
                                                      }
                                                      §§goto(addr304);
                                                   case 1:
                                                      this.addAnimation(this.animationForNormalGood);
                                                      if(!(_loc3_ || Boolean(_loc1_)))
                                                      {
                                                         addr270:
                                                         §§push(_loc1_.playEventAnimation);
                                                         if(_loc3_ || _loc3_)
                                                         {
                                                            addr269:
                                                            §§push(§§pop());
                                                         }
                                                         if(§§pop())
                                                         {
                                                            if(_loc3_ || Boolean(_loc2_))
                                                            {
                                                               this.addAnimation(this.animationForEventGood);
                                                               if(_loc3_ || Boolean(_loc1_))
                                                               {
                                                               }
                                                               break;
                                                            }
                                                            §§goto(addr289);
                                                         }
                                                         break;
                                                      }
                                                      _loc1_.playProductionAinimation = false;
                                                      if(!_loc4_)
                                                      {
                                                         return;
                                                      }
                                                      §§goto(addr294);
                                                      addr304:
                                                      return;
                                                }
                                                addr305:
                                                §§push(this._billboardObjectVo);
                                                if(!_loc4_)
                                                {
                                                   §§push(§§pop() is ScheduledDropFieldObjectVo);
                                                   if(_loc3_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(_loc3_)
                                                         {
                                                            addr523:
                                                            §§push(this._billboardObjectVo);
                                                            if(_loc3_)
                                                            {
                                                               §§push((§§pop() as ScheduledDropFieldObjectVo).playAnimation);
                                                               if(_loc3_)
                                                               {
                                                               }
                                                               addr465:
                                                               if(§§pop())
                                                               {
                                                                  if(_loc3_ || Boolean(_loc2_))
                                                                  {
                                                                     addr473:
                                                                     this.addAnimation(this.animationForEmergencyInProgress);
                                                                     addr685:
                                                                     if(!(_loc3_ || Boolean(this)))
                                                                     {
                                                                        addr592:
                                                                        §§push(this._billboardObjectVo);
                                                                        if(!_loc4_)
                                                                        {
                                                                           addr673:
                                                                           §§push(§§pop().emergencyState);
                                                                           if(_loc3_ || Boolean(this))
                                                                           {
                                                                              addr604:
                                                                              §§push(EmergencyConstants.EMERGENCY_STATUS_FAIL);
                                                                              if(!_loc4_)
                                                                              {
                                                                                 §§push(§§pop() == §§pop());
                                                                                 if(_loc3_ || Boolean(_loc1_))
                                                                                 {
                                                                                    addr616:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc3_ || Boolean(this))
                                                                                       {
                                                                                          addr624:
                                                                                          this.addAnimation(this.animationForEmergencyFailed);
                                                                                          if(_loc3_)
                                                                                          {
                                                                                             addr630:
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(this._billboardObjectVo);
                                                                                       if(!(_loc4_ && Boolean(this)))
                                                                                       {
                                                                                          §§push(§§pop().emergencyInProgress);
                                                                                          if(_loc4_ && Boolean(this))
                                                                                          {
                                                                                          }
                                                                                          addr676:
                                                                                          if(§§pop())
                                                                                          {
                                                                                             if(_loc3_)
                                                                                             {
                                                                                                this.addAnimation(this.animationForEmergencyReward);
                                                                                                if(_loc4_)
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 addr648:
                                                                                 §§push(!§§pop());
                                                                                 if(_loc3_)
                                                                                 {
                                                                                    addr652:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc3_ || Boolean(this))
                                                                                       {
                                                                                          addr667:
                                                                                          §§pop();
                                                                                          if(!_loc4_)
                                                                                          {
                                                                                             §§push(this._billboardObjectVo);
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr676);
                                                                              }
                                                                              addr675:
                                                                              §§goto(addr676);
                                                                              §§push(§§pop() == §§pop());
                                                                           }
                                                                           §§goto(addr675);
                                                                           §§push(EmergencyConstants.EMERGENCY_STATUS_SUCCESS);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        addr484:
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(this._billboardObjectVo);
                                                                  if(_loc3_ || Boolean(_loc2_))
                                                                  {
                                                                     addr494:
                                                                     §§push(§§pop().emergencyInProgress);
                                                                     if(!(_loc4_ && Boolean(this)))
                                                                     {
                                                                        §§push(!§§pop());
                                                                        if(!_loc4_)
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(_loc3_)
                                                                           {
                                                                              addr508:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(_loc4_ && Boolean(this))
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr667);
                                                                              }
                                                                              addr533:
                                                                              if(§§pop())
                                                                              {
                                                                                 if(!_loc4_)
                                                                                 {
                                                                                    this.addAnimation(this.animationForEmergencyStarted);
                                                                                    if(_loc3_ || Boolean(_loc2_))
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr630);
                                                                              }
                                                                              else
                                                                              {
                                                                                 §§push(this._billboardObjectVo);
                                                                                 if(_loc3_ || Boolean(_loc2_))
                                                                                 {
                                                                                    addr557:
                                                                                    §§push(§§pop().emergencyInProgress);
                                                                                    if(!(_loc4_ && _loc3_))
                                                                                    {
                                                                                       §§push(!§§pop());
                                                                                       if(!(_loc4_ && Boolean(_loc2_)))
                                                                                       {
                                                                                          addr573:
                                                                                          §§push(§§pop());
                                                                                          if(_loc3_ || Boolean(this))
                                                                                          {
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr652);
                                                                                    }
                                                                                    §§goto(addr676);
                                                                                 }
                                                                              }
                                                                              §§goto(addr685);
                                                                           }
                                                                           if(§§pop())
                                                                           {
                                                                              if(!_loc4_)
                                                                              {
                                                                                 addr584:
                                                                                 §§pop();
                                                                                 if(!(_loc4_ && _loc3_))
                                                                                 {
                                                                                    §§goto(addr592);
                                                                                 }
                                                                                 §§goto(addr630);
                                                                              }
                                                                              §§goto(addr648);
                                                                           }
                                                                        }
                                                                        §§goto(addr616);
                                                                     }
                                                                     §§pop();
                                                                     if(_loc3_)
                                                                     {
                                                                        §§push(this._billboardObjectVo);
                                                                        if(_loc3_)
                                                                        {
                                                                        }
                                                                        §§goto(addr557);
                                                                     }
                                                                     §§goto(addr592);
                                                                  }
                                                               }
                                                               §§goto(addr673);
                                                               §§push(§§pop().emergencyState);
                                                            }
                                                            §§push(§§pop().emergencyState);
                                                            if(!_loc4_)
                                                            {
                                                               §§push(EmergencyConstants.EMERGENCY_STATUS_STARTED);
                                                               if(!_loc4_)
                                                               {
                                                                  addr530:
                                                                  §§push(§§pop() == §§pop());
                                                                  if(_loc3_)
                                                                  {
                                                                     §§goto(addr533);
                                                                  }
                                                                  §§goto(addr584);
                                                               }
                                                               §§goto(addr675);
                                                            }
                                                            §§goto(addr673);
                                                         }
                                                         §§goto(addr685);
                                                      }
                                                      addr369:
                                                      §§push(this._billboardObjectVo);
                                                      if(_loc4_ && _loc3_)
                                                      {
                                                      }
                                                      addr442:
                                                      §§push(§§pop().emergencyState);
                                                      if(_loc3_ || Boolean(_loc2_))
                                                      {
                                                         §§push(EmergencyConstants.EMERGENCY_STATUS_STARTED);
                                                         if(!_loc4_)
                                                         {
                                                            §§push(§§pop() == §§pop());
                                                            if(!(_loc4_ && Boolean(this)))
                                                            {
                                                               addr462:
                                                               §§push(!§§pop());
                                                               if(_loc3_)
                                                               {
                                                               }
                                                               §§goto(addr573);
                                                            }
                                                            §§goto(addr465);
                                                         }
                                                         §§goto(addr530);
                                                      }
                                                      §§goto(addr604);
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(_loc3_)
                                                      {
                                                         this.addAnimation(this.animationForScheduledItem);
                                                         if(!_loc4_)
                                                         {
                                                            §§push(this._billboardObjectVo);
                                                            if(_loc3_)
                                                            {
                                                               (§§pop() as ScheduledDropFieldObjectVo).playAnimation = false;
                                                               if(!(_loc4_ && Boolean(_loc1_)))
                                                               {
                                                                  §§push(this._billboardObjectVo);
                                                                  if(_loc3_)
                                                                  {
                                                                     (§§pop() as ScheduledDropFieldObjectVo).isAnimationPlaying = true;
                                                                     if(_loc3_)
                                                                     {
                                                                        return;
                                                                     }
                                                                  }
                                                                  §§goto(addr442);
                                                               }
                                                               §§goto(addr473);
                                                            }
                                                            §§goto(addr523);
                                                         }
                                                      }
                                                      §§goto(addr624);
                                                   }
                                                   §§goto(addr369);
                                                }
                                                §§push(§§pop().hasEmergency());
                                                if(_loc3_ || Boolean(_loc1_))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         §§push(this._billboardObjectVo);
                                                         if(_loc3_ || Boolean(this))
                                                         {
                                                            §§push(§§pop().emergencyInProgress);
                                                            if(!_loc4_)
                                                            {
                                                               §§push(§§pop());
                                                               if(!(_loc4_ && Boolean(this)))
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!(_loc4_ && _loc3_))
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        if(!(_loc4_ && Boolean(_loc1_)))
                                                                        {
                                                                           §§pop();
                                                                           if(!_loc4_)
                                                                           {
                                                                              §§push(this._billboardObjectVo);
                                                                              if(!(_loc4_ && _loc3_))
                                                                              {
                                                                                 §§goto(addr369);
                                                                              }
                                                                              §§goto(addr494);
                                                                           }
                                                                           §§goto(addr473);
                                                                        }
                                                                     }
                                                                     §§goto(addr465);
                                                                  }
                                                                  §§goto(addr508);
                                                               }
                                                               §§goto(addr584);
                                                            }
                                                            §§goto(addr616);
                                                         }
                                                         §§goto(addr673);
                                                      }
                                                      §§goto(addr484);
                                                   }
                                                   else
                                                   {
                                                      this.removeCurrentAnimation();
                                                   }
                                                }
                                                §§goto(addr462);
                                             }
                                             else
                                             {
                                                §§push(ServerTagConstants.GOOD_NORMAL);
                                             }
                                             addr218:
                                             §§push(1);
                                             if(_loc4_ && Boolean(this))
                                             {
                                             }
                                             §§goto(addr231);
                                          }
                                          if(§§pop() === _loc2_)
                                          {
                                             §§goto(addr218);
                                          }
                                          else
                                          {
                                             §§push(2);
                                          }
                                          §§goto(addr231);
                                       }
                                       addr141:
                                       §§push(0);
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr231);
                                       addr141:
                                    }
                                    §§goto(addr305);
                                 }
                                 addr127:
                                 if(§§pop())
                                 {
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§goto(addr135);
                                    }
                                    §§goto(addr141);
                                 }
                                 §§goto(addr135);
                              }
                              if(§§pop())
                              {
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr141);
                              }
                              else
                              {
                                 §§push(_loc1_.playProductionAinimation);
                                 if(!(_loc4_ && Boolean(_loc1_)))
                                 {
                                    §§push(§§pop());
                                    if(_loc3_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc3_)
                                          {
                                          }
                                       }
                                       §§goto(addr270);
                                    }
                                    §§goto(addr269);
                                 }
                                 §§pop();
                                 if(!_loc4_)
                                 {
                                    §§goto(addr270);
                                 }
                              }
                              §§goto(addr231);
                           }
                           addr112:
                           if(§§pop())
                           {
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 §§pop();
                                 if(_loc3_)
                                 {
                                    §§push(Boolean(_loc1_.produceAbleGoods.length));
                                 }
                                 §§goto(addr135);
                              }
                           }
                           §§goto(addr127);
                        }
                     }
                     addr111:
                     §§goto(addr112);
                     §§push(§§pop());
                  }
                  §§push(Boolean(_loc1_.produceAbleGoods));
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr111);
                  }
                  §§goto(addr127);
               }
               return;
            }
            addr41:
            if(§§pop())
            {
               §§goto(addr42);
            }
            §§goto(addr231);
         }
         §§push(this._billboardObjectVo);
         if(_loc3_ || Boolean(_loc1_))
         {
            §§goto(addr41);
            §§push(§§pop() is ProductionFieldObjectVo);
         }
         §§goto(addr44);
      }
      
      private function get animationForEventGood() : BitmapClip
      {
         var _loc1_:MovieClip = this._loaderInstance.getFileAsMovieClip("eventProductionAnimation");
         return new BitmapClip(_loc1_,"eventProductionAnimation",12,true);
      }
      
      private function get animationForNormalGood() : BitmapClip
      {
         var _loc1_:MovieClip = this._loaderInstance.getFileAsMovieClip("crate_fold_animation");
         return new BitmapClip(_loc1_,"crate_fold_animation",12,true);
      }
      
      private function get animationForConstructionGood() : BitmapClip
      {
         var _loc1_:MovieClip = this._loaderInstance.getFileAsMovieClip("construction_animation");
         return new BitmapClip(_loc1_,"construction_animation",12,true);
      }
      
      protected function get animationForEmergencyStarted() : BitmapClip
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:MovieClip = this._loaderInstance.getFileAsMovieClip("emergency_running_animation");
         var _loc2_:BitmapClip = new BitmapClip(_loc1_,"emergencyStarted",12);
         if(_loc3_ || _loc3_)
         {
            _loc2_.playbackMode = BitmapClip.PLAYBACK_FORWARD;
         }
         return _loc2_;
      }
      
      protected function get animationForEmergencyInProgress() : BitmapClip
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:MovieClip = this._loaderInstance.getFileAsMovieClip("emergency_fighting_animation");
         var _loc2_:BitmapClip = new BitmapClip(_loc1_,"emergencyProgress",12);
         if(!_loc4_)
         {
            _loc2_.playbackMode = BitmapClip.PLAYBACK_FORWARD;
         }
         return _loc2_;
      }
      
      protected function get animationForEmergencyReward() : BitmapClip
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:MovieClip = this._loaderInstance.getFileAsMovieClip("emergency_reward_animation");
         var _loc2_:BitmapClip = new BitmapClip(_loc1_,"emergencyReward",12);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc2_.playbackMode = BitmapClip.PLAYBACK_FORWARD;
         }
         return _loc2_;
      }
      
      private function get animationForEmergencyFailed() : BitmapClip
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:MovieClip = this._loaderInstance.getFileAsMovieClip("emergency_destroyedBuilding_animation");
         var _loc2_:BitmapClip = new BitmapClip(_loc1_,"emergencyFailed",12);
         if(!_loc4_)
         {
            _loc2_.playbackMode = BitmapClip.PLAYBACK_FORWARD;
         }
         return _loc2_;
      }
      
      private function get animationForScheduledItem() : BitmapClip
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:MovieClip = null;
         var _loc2_:BitmapClip = null;
         var _loc3_:* = (this._billboardObjectVo as ScheduledDropFieldObjectVo).tagType;
         if(!_loc4_)
         {
            §§push(ServerTagConstants.CHRISTMAS_TREE);
            if(_loc5_)
            {
               §§goto(addr101);
            }
            addr101:
            §§push(_loc3_);
            if(_loc5_)
            {
               if(§§pop() === §§pop())
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(0);
                     if(_loc4_)
                     {
                        addr105:
                     }
                  }
                  §§goto(addr110);
               }
               else
               {
                  §§push(ServerTagConstants.CLIENT_OLYMPIC_STADIUM);
               }
            }
            if(§§pop() !== §§pop())
            {
               §§push(2);
            }
            addr110:
            switch(§§pop())
            {
               case 0:
                  _loc1_ = this._loaderInstance.getFileAsMovieClip("christmas_tree_animation");
                  _loc2_ = new BitmapClip(_loc1_,"christmasTree",12,true);
                  if(!_loc4_)
                  {
                     addr112:
                     if(_loc2_)
                     {
                        if(_loc5_)
                        {
                        }
                     }
                     break;
                  }
                  _loc2_.playbackMode = BitmapClip.PLAYBACK_FORWARD;
                  break;
               case 1:
                  _loc1_ = this._loaderInstance.getFileAsMovieClip("olympic_torch_animation");
                  _loc2_ = new BitmapClip(_loc1_,"olympicTorch",12,true);
                  §§goto(addr112);
               default:
                  §§goto(addr112);
            }
            return _loc2_;
            §§push(_loc3_);
         }
         §§push(1);
         if(!_loc4_)
         {
            §§goto(addr105);
         }
         §§goto(addr110);
      }
      
      protected function addAnimation(param1:BitmapClip) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         do
         {
            if(!this._targetContainer.numChildren)
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  this._targetContainer.addChild(param1);
                  if(_loc3_)
                  {
                     break;
                  }
                  §§goto(addr69);
               }
               break;
            }
            this._targetContainer.removeChildAt(0);
         }
         while(!(_loc2_ && _loc3_));
         
         this.checkContainerPosition();
         if(_loc3_ || _loc2_)
         {
            param1.play();
         }
         addr69:
      }
      
      protected function removeCurrentAnimation() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         while(this._targetContainer.numChildren)
         {
            this._targetContainer.removeChildAt(0);
            if(_loc1_ && _loc1_)
            {
               break;
            }
         }
      }
   }
}

