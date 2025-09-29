package net.bigpoint.cityrama.controller.field
{
   import com.greensock.TweenMax;
   import flash.display.Sprite;
   import flash.events.Event;
   import net.bigpoint.cityrama.controller.EventAssetPackageLoaderFactory;
   import net.bigpoint.cityrama.model.ServerBalanceParameterConstants;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.events.vo.EventQuestVo;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.field.vo.CitySquareFieldObjectVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.preloader.CvTagProxy;
   import net.bigpoint.cityrama.model.preloader.FileRuntimeLoadServiceProxy;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CitySquareFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ProductionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.fieldObjects.PreloadableDisplayObject;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CitySquareInfieldOperationCommand extends SimpleCommand implements ICommand
   {
      private var _currentAsset:PreloadableDisplayObject;
      
      private var _citySquareDirty:Boolean;
      
      public function CitySquareInfieldOperationCommand()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc7_:GameConfigProxy = null;
         var _loc8_:TimerProxy = null;
         var _loc9_:EventQuestVo = null;
         var _loc10_:* = NaN;
         var _loc11_:ProductionFieldObject = null;
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         var _loc3_:CitySquareFieldObject = _loc2_.getCitySquare();
         var _loc4_:FileRuntimeLoadServiceProxy = facade.retrieveProxy(FileRuntimeLoadServiceProxy.NAME) as FileRuntimeLoadServiceProxy;
         if(_loc15_)
         {
            if(_loc3_ == null)
            {
               if(_loc15_)
               {
               }
            }
            else
            {
               this._citySquareDirty = false;
            }
            var _loc5_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
            var _loc6_:CvTagProxy = super.facade.retrieveProxy(CvTagProxy.NAME) as CvTagProxy;
            if(!_loc14_)
            {
               if(_loc5_.expiredEventQuest != null)
               {
                  if(_loc15_ || Boolean(this))
                  {
                     §§push(this);
                     §§push(_loc3_.citySquareFieldObjectVo.currentEventState == CitySquareFieldObjectVo.EXPIRED);
                     if(!(_loc14_ && Boolean(this)))
                     {
                        §§push(!§§pop());
                     }
                     §§pop()._citySquareDirty = §§pop();
                     if(!_loc15_)
                     {
                        addr415:
                        §§push(_loc3_.citySquareFieldObjectVo);
                        if(!_loc14_)
                        {
                           addr419:
                           §§push(_loc5_.runningEventQuest);
                           if(_loc15_)
                           {
                              §§pop().currentEventGfxId = §§pop().quests[0].config.gfxId;
                              addr492:
                              if(!_loc14_)
                              {
                                 addr431:
                                 §§push(_loc3_.citySquareFieldObjectVo);
                              }
                              for each(_loc11_ in _loc2_.productionBuildingList)
                              {
                                 _loc11_.productionFieldObjectVo.currentRunningEventGFXId = _loc5_.currentRunningEventQuestGfxId;
                              }
                              if(_loc14_ && Boolean(_loc3_))
                              {
                                 addr589:
                              }
                           }
                           addr436:
                           §§pop().currentEventStage = §§pop().currentActiveStage;
                           addr435:
                           if(!_loc14_)
                           {
                              addr439:
                              this._currentAsset = new PreloadableDisplayObject(new Sprite(),_loc4_.service.getLoaderForObjectInstance(EventAssetPackageLoaderFactory.SWF_LOADER_EVENT_PREFIX + _loc5_.runningEventQuest.quests[0].config.gfxId,_loc5_.runningEventQuest.quests[0].config.gfxId.toString() + "_FieldItem",true,true));
                              if(_loc14_)
                              {
                              }
                              this._currentAsset.addEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.delayedChangeAsset);
                              addr485:
                              §§goto(addr492);
                           }
                           §§push(this._currentAsset);
                           if(_loc15_ || Boolean(_loc2_))
                           {
                              addr481:
                              if(!§§pop().loadComplete)
                              {
                                 if(!_loc14_)
                                 {
                                    §§goto(addr485);
                                 }
                              }
                              §§goto(addr492);
                           }
                           §§goto(addr485);
                        }
                        §§goto(addr435);
                        §§push(_loc5_.runningEventQuest);
                     }
                  }
                  _loc7_ = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
                  _loc8_ = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
                  §§push((_loc9_ = _loc5_.expiredEventQuest).quests[0].questDto.endTimeStamp + _loc7_.config.balanceParameters[ServerBalanceParameterConstants.UPSELLING_OVERTIME].value);
                  if(!(_loc14_ && Boolean(param1)))
                  {
                     _loc10_ = §§pop();
                     if(_loc15_)
                     {
                        §§push(Boolean(_loc9_));
                        if(_loc15_)
                        {
                           if(§§pop())
                           {
                              if(_loc14_ && Boolean(_loc3_))
                              {
                              }
                           }
                           addr174:
                           if(§§pop())
                           {
                              if(!(_loc14_ && Boolean(_loc3_)))
                              {
                                 addr182:
                                 §§push(_loc3_.citySquareFieldObjectVo);
                                 if(_loc15_)
                                 {
                                    §§push(CitySquareFieldObjectVo.EXPIRED);
                                    if(!_loc14_)
                                    {
                                       §§pop().currentEventState = §§pop();
                                       if(_loc15_ || Boolean(param1))
                                       {
                                       }
                                       addr211:
                                       this._currentAsset = new PreloadableDisplayObject(new Sprite(),_loc4_.service.getLoaderForObjectInstance(_loc3_.citySquareFieldObjectVo.configPlayfieldItemVo.animatedSwfName,_loc3_.citySquareFieldObjectVo.configPlayfieldItemVo.animatedSwfName,true,true));
                                    }
                                 }
                                 addr203:
                                 §§pop().currentEventState = §§pop();
                                 if(!(_loc14_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr211);
                                 }
                              }
                           }
                           else
                           {
                              §§push(_loc3_.citySquareFieldObjectVo);
                           }
                           §§goto(addr203);
                           §§push(CitySquareFieldObjectVo.NONE);
                        }
                        §§pop();
                        if(!_loc14_)
                        {
                           §§push(_loc8_.currentTimeStamp);
                        }
                        §§goto(addr182);
                     }
                     §§goto(addr211);
                  }
                  §§goto(addr174);
                  §§push(§§pop() < _loc10_);
               }
               else if(_loc5_.finishedEventQuest != null)
               {
                  if(_loc15_ || Boolean(_loc2_))
                  {
                     §§push(this);
                     §§push(_loc3_.citySquareFieldObjectVo.currentEventState == CitySquareFieldObjectVo.FINISHED);
                     if(!(_loc14_ && Boolean(this)))
                     {
                        §§push(!§§pop());
                     }
                     §§pop()._citySquareDirty = §§pop();
                     if(_loc15_ || Boolean(this))
                     {
                        §§push(_loc3_.citySquareFieldObjectVo);
                        if(_loc15_)
                        {
                           §§push(CitySquareFieldObjectVo.FINISHED);
                           if(_loc15_ || Boolean(this))
                           {
                              §§pop().currentEventState = §§pop();
                              if(!_loc14_)
                              {
                                 §§push(_loc3_.citySquareFieldObjectVo);
                                 if(_loc14_)
                                 {
                                 }
                                 §§goto(addr419);
                              }
                              addr376:
                           }
                           addr412:
                           §§pop().currentEventState = §§pop();
                           if(_loc14_)
                           {
                           }
                           §§goto(addr439);
                        }
                        §§push(_loc5_.finishedEventQuest.currentRewardStage);
                        if(!_loc14_)
                        {
                           §§pop().currentEventStage = §§pop();
                           if(_loc15_)
                           {
                              this._currentAsset = new PreloadableDisplayObject(new Sprite(),_loc4_.service.getLoaderForObjectInstance(EventAssetPackageLoaderFactory.SWF_LOADER_EVENT_PREFIX + _loc5_.finishedEventQuest.quests[0].config.gfxId,_loc5_.finishedEventQuest.quests[0].config.gfxId.toString() + "_FieldItem",true,true));
                              if(!(_loc14_ && Boolean(this)))
                              {
                                 §§push(this._currentAsset);
                                 if(!_loc14_)
                                 {
                                    §§push(§§pop().loadComplete);
                                    if(_loc15_ || Boolean(_loc3_))
                                    {
                                       if(!§§pop())
                                       {
                                          if(_loc15_ || Boolean(_loc3_))
                                          {
                                             §§push(this._currentAsset);
                                             if(_loc14_)
                                             {
                                             }
                                             §§goto(addr481);
                                          }
                                       }
                                       §§goto(addr376);
                                    }
                                    §§goto(addr481);
                                 }
                                 §§push(PreloadableDisplayObject.PRELOADING_COMPLETE);
                                 if(!_loc14_)
                                 {
                                    §§pop().addEventListener(§§pop(),this.delayedChangeAsset);
                                    if(!(_loc14_ && Boolean(param1)))
                                    {
                                       §§goto(addr376);
                                    }
                                 }
                                 §§goto(addr439);
                              }
                              §§goto(addr431);
                           }
                        }
                        §§goto(addr436);
                     }
                     §§goto(addr419);
                  }
                  §§goto(addr415);
               }
               else if(_loc5_.runningEventQuest != null)
               {
                  if(_loc15_ || Boolean(_loc2_))
                  {
                  }
                  §§goto(addr439);
               }
               else if(_loc5_.availableEventQuests.length != 0)
               {
                  if(!_loc14_)
                  {
                     §§push(this);
                     §§push(_loc3_.citySquareFieldObjectVo.currentEventState == CitySquareFieldObjectVo.AVAILIBLE);
                     if(!_loc14_)
                     {
                        §§push(!§§pop());
                     }
                     §§pop()._citySquareDirty = §§pop();
                     if(_loc15_ || Boolean(_loc2_))
                     {
                        §§push(_loc3_.citySquareFieldObjectVo);
                        if(_loc15_)
                        {
                           §§push(CitySquareFieldObjectVo.AVAILIBLE);
                           if(!(_loc14_ && Boolean(_loc3_)))
                           {
                              §§pop().currentEventState = §§pop();
                              if(!_loc14_)
                              {
                                 this._currentAsset = new PreloadableDisplayObject(new Sprite(),_loc4_.service.getLoaderForObjectInstance(_loc3_.citySquareFieldObjectVo.configPlayfieldItemVo.animatedSwfName,_loc3_.citySquareFieldObjectVo.configPlayfieldItemVo.animatedSwfName,true,true));
                                 if(!(_loc14_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr589);
                                 }
                                 else
                                 {
                                    addr636:
                                    §§push(_loc3_.citySquareFieldObjectVo);
                                 }
                              }
                           }
                           addr640:
                           §§pop().currentEventState = §§pop();
                        }
                        §§goto(addr640);
                        §§push(CitySquareFieldObjectVo.NONE);
                     }
                     else
                     {
                        addr623:
                        §§push(this);
                        §§push(_loc3_.citySquareFieldObjectVo.currentEventState == CitySquareFieldObjectVo.NONE);
                        if(!_loc14_)
                        {
                           §§push(!§§pop());
                        }
                        §§pop()._citySquareDirty = §§pop();
                        if(_loc15_)
                        {
                           §§goto(addr636);
                        }
                     }
                  }
               }
               else
               {
                  this._currentAsset = new PreloadableDisplayObject(new Sprite(),_loc4_.service.getLoaderForObjectInstance(_loc3_.citySquareFieldObjectVo.configPlayfieldItemVo.animatedSwfName,_loc3_.citySquareFieldObjectVo.configPlayfieldItemVo.animatedSwfName,true,true));
                  if(!(_loc14_ && Boolean(_loc2_)))
                  {
                     §§goto(addr623);
                  }
               }
               this.delayedChangeAsset();
               return;
            }
            §§push(this);
            §§push(_loc3_.citySquareFieldObjectVo.currentEventState == CitySquareFieldObjectVo.RUNNING);
            if(_loc15_)
            {
               §§push(!§§pop());
            }
            §§pop()._citySquareDirty = §§pop();
            if(_loc15_)
            {
               §§push(_loc3_.citySquareFieldObjectVo);
               if(!(_loc14_ && Boolean(_loc2_)))
               {
                  §§goto(addr412);
                  §§push(CitySquareFieldObjectVo.RUNNING);
               }
               §§goto(addr419);
            }
            §§goto(addr431);
         }
      }
      
      private function delayedChangeAsset(param1:Event = null) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(_loc5_ || Boolean(this))
         {
            this._currentAsset.removeEventListener(PreloadableDisplayObject.PRELOADING_COMPLETE,this.delayedChangeAsset);
         }
         var _loc2_:PlayfieldObjectsProxy = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         if(_loc5_ || Boolean(this))
         {
            if(!_loc2_)
            {
               if(_loc5_)
               {
               }
            }
            addr61:
            var _loc3_:CitySquareFieldObject = _loc2_.getCitySquare();
            var _loc4_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
            if(_loc5_)
            {
               if(_loc3_ != null)
               {
                  if(_loc6_ && Boolean(this))
                  {
                  }
                  addr102:
                  _loc3_.invalidateIconStateManager();
               }
               §§goto(addr104);
            }
            _loc3_.changeInfieldAsset(this._currentAsset);
            if(!_loc6_)
            {
               _loc3_.invalidateEstablishedManager();
               if(_loc5_)
               {
               }
               addr104:
               return;
            }
            §§goto(addr102);
         }
         TweenMax.delayedCall(2,this.delayedChangeAsset);
         if(!_loc6_)
         {
            return;
         }
         §§goto(addr61);
      }
   }
}

