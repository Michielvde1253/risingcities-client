package net.bigpoint.cityrama.view.citysquare.ui.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.model.common.vo.StepMarkerVo;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeStepDetailViewVo;
   import net.bigpoint.cityrama.view.citysquare.ui.components.events.CitysquareRewardPreviewButtonPressedEvent;
   import net.bigpoint.cityrama.view.citysquare.ui.vo.ChallengeBarVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.StepMarkerBarComponent;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class CitySquareEventPopup extends PaperPopupWindow
   {
      public static const OPEN_REWARD_PREVIEW:String = "OPEN_REWARD_PREVIEW";
      
      public static const OPEN_DEPOSIT_MINILAYER:String = "OPEN_DEPOSIT_MINILAYER";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         OPEN_REWARD_PREVIEW = "OPEN_REWARD_PREVIEW";
         if(_loc2_ || _loc1_)
         {
            OPEN_DEPOSIT_MINILAYER = "OPEN_DEPOSIT_MINILAYER";
            if(_loc2_)
            {
               _skinParts = {
                  "moveArea":false,
                  "closeButton":false,
                  "controlBarGroup":false,
                  "contentGroup":false,
                  "backButton":false,
                  "tabBar":false,
                  "sideMenu":false,
                  "titleDisplay":false
               };
            }
         }
      }
      
      private var _1396253357barOne:ChallengeBarComponent;
      
      private var _1396248263barTwo:ChallengeBarComponent;
      
      private var _756762963bubbleGroup:Group;
      
      private var _812351090challengeName:LocaLabel;
      
      private var _1577357232challengeProgress:StepMarkerBarComponent;
      
      private var _378557844eventButton:MultistateButton;
      
      private var _1917266112eventMainText:LocaLabel;
      
      private var _1835748386eventRuntime:LocaLabel;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var _2076478802timerbar:TimerBarComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CitySquareDetailViewVo;
      
      private var _dataIsDirty:Boolean;
      
      private var _time:Number = 0;
      
      private var _timer:Timer;
      
      private var _timerIsDirty:Boolean;
      
      private var _globalTime:Number = 0;
      
      public function CitySquareEventPopup()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_)
            {
            }
            addr66:
            this.height = 430;
            if(_loc2_ || _loc2_)
            {
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._CitySquareEventPopup_Array1_c);
               if(!(_loc1_ && _loc1_))
               {
                  this.addEventListener("creationComplete",this.___CitySquareEventPopup_PaperPopupWindow1_creationComplete);
               }
            }
            §§goto(addr101);
         }
         mx_internal::_document = this;
         if(_loc2_ || Boolean(this))
         {
            this.styleName = "citysquare";
            if(_loc2_ || _loc1_)
            {
            }
            addr101:
            return;
         }
         this.showBackButton = true;
         if(!(_loc1_ && Boolean(this)))
         {
            this.width = 785;
            if(!_loc1_)
            {
               §§goto(addr66);
            }
         }
         §§goto(addr66);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            title = LocaUtils.getString("rcl.citysquare.popup.overview","rcl.citysquare.popup.overview.popupheader");
            if(_loc2_)
            {
            }
            this.challengeProgress.addEventListener(StepMarkerBarComponent.MARKER_CLICKED,this.handleMarkerClicked);
            §§goto(addr118);
         }
         §§push(this.eventButton);
         if(!(_loc1_ && Boolean(this)))
         {
            §§push("gui_popups_miniLayer");
            if(!_loc1_)
            {
               §§pop().libNameLeft = §§pop();
               if(!(_loc1_ && _loc2_))
               {
                  §§goto(addr61);
               }
               §§goto(addr141);
            }
            §§pop().imageNameLeft = §§pop();
            if(!_loc1_)
            {
               §§push(this.eventButton);
               if(_loc2_)
               {
                  addr61:
                  §§push(this.eventButton);
                  if(!_loc1_)
                  {
                     §§push("button_icon_goto");
                  }
                  §§pop().skin.setCurrentState("down");
                  if(_loc2_ || Boolean(this))
                  {
                     §§push(this.eventButton);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr141);
                  }
                  §§goto(addr118);
               }
            }
            §§goto(addr141);
         }
         §§pop().skin.setCurrentState("up");
         if(_loc2_ || _loc1_)
         {
            this._timer = new Timer(1000);
            if(!(_loc1_ && _loc1_))
            {
               this._timer.addEventListener(TimerEvent.TIMER,this.onTick);
               if(_loc2_)
               {
               }
               §§goto(addr141);
            }
            this._timer.start();
            if(!_loc1_)
            {
               addr118:
               if(!(_loc1_ && _loc2_))
               {
                  addr141:
                  this.eventButton.addEventListener(MouseEvent.CLICK,this.handleEventButtonClick);
                  if(!_loc1_)
                  {
                     addr148:
                     this.setTooltips();
                  }
               }
               return;
            }
         }
         §§goto(addr148);
      }
      
      private function handleMarkerClicked(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:CitysquareRewardPreviewButtonPressedEvent = new CitysquareRewardPreviewButtonPressedEvent(OPEN_REWARD_PREVIEW);
         if(!_loc3_)
         {
            _loc2_.challengeNumber = this.challengeProgress.clickedMarkerIndex + 1;
            if(_loc4_)
            {
            }
            §§goto(addr40);
         }
         dispatchEvent(_loc2_);
         addr40:
      }
      
      private function setTooltips() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this.eventButton.toolTip = LocaUtils.getString("rcl.citysquare.popup.tooltips","rcl.citysquare.popup.tooltips.depositbutton");
            if(_loc2_)
            {
            }
            §§goto(addr43);
         }
         this.timerbar.toolTip = LocaUtils.getString("rcl.citysquare.popup.tooltips","rcl.citysquare.popup.tooltips.eventruntime");
         addr43:
      }
      
      private function onTick(param1:TimerEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            var _loc2_:* = this;
            §§push(_loc2_._time);
            if(!_loc5_)
            {
               §§push(§§pop() + 1);
            }
            var _loc3_:* = §§pop();
            if(_loc4_)
            {
               _loc2_._time = _loc3_;
            }
            if(_loc4_)
            {
               this._timerIsDirty = true;
               if(_loc5_)
               {
               }
               §§goto(addr46);
            }
         }
         invalidateProperties();
         addr46:
      }
      
      private function handleEventButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event(OPEN_DEPOSIT_MINILAYER));
         }
      }
      
      public function set data(param1:CitySquareDetailViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._data = param1;
            if(!(_loc3_ && _loc3_))
            {
               this._dataIsDirty = true;
               if(_loc2_ || _loc3_)
               {
                  this._timerIsDirty = true;
                  if(_loc3_)
                  {
                  }
               }
            }
            invalidateProperties();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc16_:Boolean = true;
         var _loc17_:Boolean = false;
         var _loc1_:Vector.<ChallengeBarComponent> = null;
         var _loc2_:* = 0;
         var _loc3_:EventChallengeStepDetailViewVo = null;
         var _loc4_:EventChallengeDetailViewVo = null;
         var _loc5_:ChallengeBarVo = null;
         var _loc6_:StepMarkerVo = null;
         var _loc7_:* = NaN;
         var _loc8_:* = NaN;
         var _loc9_:* = 0;
         var _loc10_:ChallengeBarComponent = null;
         if(_loc16_ || Boolean(_loc1_))
         {
            super.commitProperties();
            if(_loc16_ || Boolean(_loc1_))
            {
               addr82:
               §§push(this._dataIsDirty);
               if(!_loc17_)
               {
                  §§push(§§pop());
                  if(!(_loc17_ && Boolean(_loc1_)))
                  {
                     if(§§pop())
                     {
                        if(!_loc17_)
                        {
                           §§pop();
                           if(_loc16_ || Boolean(_loc1_))
                           {
                           }
                           addr100:
                           _loc1_ = new <ChallengeBarComponent>[this.barOne,this.barTwo];
                           if(!(_loc17_ && Boolean(this)))
                           {
                              §§push(0);
                              if(_loc16_ || Boolean(this))
                              {
                                 _loc2_ = §§pop();
                              }
                              §§goto(addr135);
                           }
                           addr135:
                           for each(_loc4_ in this._data.eventList[0].listOfChallenges)
                           {
                              §§push(_loc4_.state);
                              if(!(_loc17_ && Boolean(this)))
                              {
                                 §§push(QuestSystemStateConst.VALID);
                                 if(_loc16_ || Boolean(_loc2_))
                                 {
                                    addr189:
                                    §§push(§§pop() == §§pop());
                                    if(_loc16_)
                                    {
                                       if(!§§pop())
                                       {
                                          if(!(_loc17_ && Boolean(_loc1_)))
                                          {
                                             §§pop();
                                             addr393:
                                             if(_loc16_)
                                             {
                                                §§push(_loc4_.state);
                                             }
                                             break;
                                          }
                                       }
                                    }
                                    if(!§§pop())
                                    {
                                       continue;
                                    }
                                    if(!(_loc17_ && Boolean(_loc2_)))
                                    {
                                       var _loc13_:* = 0;
                                       if(_loc16_ || Boolean(this))
                                       {
                                          for each(_loc3_ in _loc4_.listOfSteps)
                                          {
                                             _loc10_ = _loc1_[_loc2_];
                                             _loc5_ = new ChallengeBarVo();
                                             _loc5_.isEventGood = _loc3_.targetGoodIsEventGood;
                                             if(_loc16_)
                                             {
                                                _loc5_.maxValue = _loc3_.eventStockTarget;
                                                if(_loc16_)
                                                {
                                                   §§push(_loc5_);
                                                   if(!(_loc17_ && Boolean(_loc3_)))
                                                   {
                                                      addr280:
                                                      if(_loc4_.state != QuestSystemStateConst.DONE)
                                                      {
                                                         §§push(_loc3_.eventStock);
                                                         if(_loc16_ || Boolean(_loc3_))
                                                         {
                                                            §§push(§§pop());
                                                         }
                                                      }
                                                      §§pop().currentValue = §§pop();
                                                      if(_loc16_)
                                                      {
                                                         _loc5_.goodGFXId = _loc3_.gfxId;
                                                         if(_loc16_)
                                                         {
                                                            _loc5_.goodLocaleId = _loc3_.localeId;
                                                            if(_loc16_ || Boolean(_loc2_))
                                                            {
                                                               _loc5_.eventGFXId = this._data.eventList[0].gfxId;
                                                               if(_loc17_)
                                                               {
                                                               }
                                                            }
                                                            addr325:
                                                            _loc5_.elementId = _loc3_.questElementId;
                                                            if(!_loc17_)
                                                            {
                                                               _loc5_.questId = _loc3_.questId;
                                                               if(_loc17_ && Boolean(_loc3_))
                                                               {
                                                               }
                                                               addr377:
                                                               _loc10_.visible = _loc10_.includeInLayout = true;
                                                               if(_loc16_)
                                                               {
                                                                  _loc2_++;
                                                               }
                                                               continue;
                                                            }
                                                         }
                                                      }
                                                      _loc5_.upsellingPrice = _loc3_.instantFinishPrice;
                                                      if(!_loc16_)
                                                      {
                                                         continue;
                                                      }
                                                      _loc5_.upsellingAffordable = _loc3_.upsellingAffordable;
                                                      if(!_loc16_)
                                                      {
                                                         continue;
                                                      }
                                                      _loc10_.data = _loc5_;
                                                      if(!(_loc16_ || Boolean(_loc2_)))
                                                      {
                                                         continue;
                                                      }
                                                      §§goto(addr377);
                                                   }
                                                   §§push(_loc3_.eventStockTarget);
                                                   if(!(_loc17_ && Boolean(_loc1_)))
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc17_ && Boolean(this))
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr280);
                                                }
                                                _loc5_.eventLocalId = this._data.eventList[0].localeId;
                                                if(!(_loc16_ || Boolean(_loc2_)))
                                                {
                                                   continue;
                                                }
                                                §§goto(addr325);
                                             }
                                             _loc5_.questType = _loc3_.questType;
                                             if(_loc16_)
                                             {
                                                §§goto(addr280);
                                             }
                                             §§goto(addr377);
                                          }
                                       }
                                    }
                                    §§goto(addr393);
                                 }
                                 addr188:
                                 §§goto(addr189);
                                 §§push(§§pop() == §§pop());
                              }
                              §§goto(addr188);
                              §§push(QuestSystemStateConst.DONE);
                           }
                           _loc6_ = new StepMarkerVo();
                           if(_loc16_)
                           {
                              §§push(0);
                              if(!_loc17_)
                              {
                                 §§push(§§pop());
                                 if(_loc16_)
                                 {
                                    _loc7_ = §§pop();
                                    if(_loc16_ || Boolean(_loc3_))
                                    {
                                       addr437:
                                       §§push(0);
                                       if(!(_loc17_ && Boolean(_loc1_)))
                                       {
                                          §§push(§§pop());
                                       }
                                       var _loc11_:* = §§pop();
                                       if(_loc16_ || Boolean(_loc3_))
                                       {
                                          for each(_loc4_ in this._data.eventList[0].listOfChallenges)
                                          {
                                             if(_loc17_)
                                             {
                                                continue;
                                             }
                                             §§push(_loc9_);
                                             if(!_loc17_)
                                             {
                                                if(§§pop() == this._data.eventList[0].listOfChallenges.length - 1)
                                                {
                                                   if(_loc16_ || Boolean(_loc2_))
                                                   {
                                                      _loc6_.stepInactiveStyles.push("challengeInactivelast");
                                                      if(!_loc17_)
                                                      {
                                                         _loc6_.stepActiveStyles.push("lastActive");
                                                         if(!_loc16_)
                                                         {
                                                            addr500:
                                                            _loc6_.stepActiveStyles.push("active");
                                                            if(!_loc16_)
                                                            {
                                                               continue;
                                                            }
                                                         }
                                                         _loc6_.hasLastInterval = false;
                                                         if(_loc16_ || Boolean(_loc2_))
                                                         {
                                                         }
                                                      }
                                                      addr653:
                                                      _loc6_.progressSteps.push(_loc8_);
                                                      if(_loc16_ || Boolean(_loc3_))
                                                      {
                                                         _loc9_++;
                                                      }
                                                   }
                                                   continue;
                                                }
                                                _loc6_.stepInactiveStyles.push("challengeInactive");
                                                if(!_loc17_)
                                                {
                                                   §§goto(addr500);
                                                }
                                                §§push(0);
                                             }
                                             _loc13_ = §§pop();
                                             if(_loc16_)
                                             {
                                                for each(_loc3_ in _loc4_.listOfSteps)
                                                {
                                                   if(_loc16_)
                                                   {
                                                      §§push(_loc8_);
                                                      if(_loc16_ || Boolean(_loc2_))
                                                      {
                                                         §§push(_loc3_.eventStockTarget);
                                                         if(!_loc17_)
                                                         {
                                                            addr646:
                                                            §§push(§§pop() + §§pop());
                                                            if(!_loc17_)
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc16_ || Boolean(this))
                                                               {
                                                               }
                                                               addr640:
                                                               §§push(_loc3_.eventStock);
                                                            }
                                                            _loc7_ = §§pop();
                                                            continue;
                                                         }
                                                         addr642:
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc16_)
                                                         {
                                                            §§push(§§pop());
                                                         }
                                                         §§goto(addr646);
                                                      }
                                                      _loc8_ = §§pop();
                                                      if(_loc17_)
                                                      {
                                                         continue;
                                                      }
                                                   }
                                                   §§push(_loc4_.state);
                                                   if(_loc16_ || Boolean(_loc1_))
                                                   {
                                                      §§push(QuestSystemStateConst.DONE);
                                                      if(!(_loc17_ && Boolean(this)))
                                                      {
                                                         §§push(§§pop() == §§pop());
                                                         if(_loc16_ || Boolean(_loc2_))
                                                         {
                                                            if(!§§pop())
                                                            {
                                                               if(_loc17_)
                                                               {
                                                               }
                                                            }
                                                            addr597:
                                                            if(§§pop())
                                                            {
                                                               if(!_loc17_)
                                                               {
                                                                  §§push(_loc7_);
                                                                  if(_loc16_)
                                                                  {
                                                                     §§push(_loc3_.eventStockTarget);
                                                                     if(!(_loc17_ && Boolean(_loc1_)))
                                                                     {
                                                                        §§push(§§pop() + §§pop());
                                                                        if(_loc16_ || Boolean(_loc1_))
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(_loc16_)
                                                                           {
                                                                           }
                                                                        }
                                                                        §§goto(addr640);
                                                                     }
                                                                     §§goto(addr642);
                                                                  }
                                                                  _loc7_ = §§pop();
                                                                  if(_loc17_ && Boolean(_loc1_))
                                                                  {
                                                                  }
                                                               }
                                                               continue;
                                                            }
                                                            §§push(_loc7_);
                                                            if(_loc16_ || Boolean(_loc3_))
                                                            {
                                                               §§goto(addr640);
                                                            }
                                                            §§goto(addr646);
                                                         }
                                                         §§pop();
                                                         if(_loc17_)
                                                         {
                                                            continue;
                                                         }
                                                         §§push(_loc4_.state);
                                                      }
                                                      addr596:
                                                      §§goto(addr597);
                                                      §§push(§§pop() == §§pop());
                                                   }
                                                   §§goto(addr596);
                                                   §§push(QuestSystemStateConst.SUBMITTED);
                                                }
                                             }
                                             if(_loc17_)
                                             {
                                                continue;
                                             }
                                             §§goto(addr653);
                                          }
                                       }
                                       if(!(_loc17_ && Boolean(_loc2_)))
                                       {
                                          _loc6_.currentProgress = _loc7_;
                                          if(!_loc17_)
                                          {
                                             addr681:
                                             this.challengeProgress.data = _loc6_;
                                             if(_loc16_ || Boolean(_loc2_))
                                             {
                                                this.eventRuntime.text = LocaUtils.getString("rcl.citysquare.popup.overview","rcl.citysquare.popup.overview.eventlifetime");
                                                if(_loc17_)
                                                {
                                                }
                                             }
                                          }
                                          §§goto(addr719);
                                       }
                                    }
                                    §§goto(addr717);
                                 }
                                 _loc8_ = §§pop();
                                 if(_loc16_)
                                 {
                                    §§push(0);
                                    if(_loc16_)
                                    {
                                    }
                                    §§goto(addr437);
                                 }
                              }
                              _loc9_ = §§pop();
                              if(_loc16_)
                              {
                                 §§goto(addr437);
                                 §§push(0);
                              }
                              §§goto(addr681);
                           }
                           this.eventButton.label = LocaUtils.getString("rcl.citysquare.popup.runningevent","rcl.citysquare.popup.runningevent.button.deposit");
                           if(_loc16_)
                           {
                              addr717:
                              this.checkEventAssets();
                              §§goto(addr719);
                           }
                           addr719:
                           if(this._timerIsDirty)
                           {
                              if(_loc16_ || Boolean(_loc1_))
                              {
                                 this._timerIsDirty = false;
                                 if(!_loc17_)
                                 {
                                    this.setTimer();
                                 }
                              }
                           }
                           return;
                           §§push(0);
                        }
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc16_ || Boolean(_loc1_))
                  {
                     this._dataIsDirty = false;
                     if(_loc17_)
                     {
                     }
                     §§goto(addr100);
                  }
               }
               §§goto(addr719);
            }
            this._globalTime = this._data.time;
            §§goto(addr100);
         }
         §§goto(addr82);
         §§push(Boolean(this._data));
      }
      
      private function setTimer() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = NaN;
         §§push(LocaUtils);
         §§push(this._data.eventList[0].listOfChallenges[0].fullRuntime - (this._time + this._globalTime) * 1000);
         if(!_loc4_)
         {
            §§push(§§pop() / 1000);
         }
         §§push(§§pop().getDaysFromSeconds(§§pop()));
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         if(_loc3_)
         {
            addr93:
            addr95:
            §§push(_loc1_);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               if(§§pop() >= 2)
               {
                  if(_loc4_)
                  {
                  }
                  §§goto(addr268);
               }
               else
               {
                  §§push(this.timerbar);
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     addr187:
                     §§push(§§pop().progressBar);
                     if(!_loc4_)
                     {
                        addr190:
                        §§push(LocaUtils);
                        §§push(this._data.eventList[0].listOfChallenges[0].fullRuntime - (this._time + this._globalTime) * 1000);
                        if(!_loc4_)
                        {
                           §§push(§§pop() / 1000);
                        }
                        §§pop().label = §§pop().getDuration(§§pop());
                        if(_loc3_ || _loc1_)
                        {
                           addr221:
                           §§push(this.timerbar);
                        }
                        §§goto(addr268);
                     }
                     §§goto(addr224);
                  }
               }
               addr224:
               §§push(1);
               §§push(this._data.eventList[0].listOfChallenges[0].fullRuntime - (this._time + this._globalTime) * 1000);
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§pop() / this._data.eventList[0].listOfChallenges[0].fullRuntime);
               }
               §§pop().progress = §§pop() - §§pop();
               addr268:
               return;
               §§push(§§pop().progressBar);
            }
            if(§§pop() - _loc2_ < 0)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§push(this.timerbar);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(§§pop().progressBar);
                     if(!_loc4_)
                     {
                        §§push(LocaUtils);
                        §§push("rcl.misc.timeconventions");
                        §§push("rcl.misc.timeconventions.specificDays");
                        §§push(">");
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           §§push(§§pop() + _loc1_);
                        }
                        §§push(§§pop().getString(§§pop(),§§pop(),null));
                        if(!_loc4_)
                        {
                           §§pop().label = §§pop();
                           if(_loc4_ && Boolean(_loc2_))
                           {
                           }
                        }
                        §§goto(addr268);
                     }
                     else
                     {
                        §§goto(addr190);
                     }
                  }
                  §§goto(addr224);
               }
               addr177:
               §§goto(addr221);
            }
            else
            {
               §§push(this.timerbar);
               if(_loc4_)
               {
               }
               §§goto(addr187);
            }
            §§goto(addr187);
         }
         §§push(LocaUtils);
         §§push(this._data.eventList[0].listOfChallenges[0].fullRuntime - (this._time + this._globalTime) * 1000);
         if(_loc3_)
         {
            §§push(§§pop() / 1000);
         }
         §§push(§§pop().getExactDaysFromSecond(§§pop()));
         if(_loc3_ || Boolean(_loc2_))
         {
            §§push(§§pop());
            if(!_loc4_)
            {
               _loc2_ = §§pop();
               if(_loc3_)
               {
                  §§goto(addr93);
                  §§push(_loc1_);
               }
               §§goto(addr221);
            }
         }
         §§goto(addr95);
      }
      
      private function checkEventAssets() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:EventChallengeDetailViewVo = null;
         if(!_loc6_)
         {
            §§push(this.polaroidImage);
            if(!(_loc6_ && _loc1_))
            {
               addr43:
               §§push(this._data);
               if(_loc5_)
               {
                  §§pop().dynaSWFFileName = §§pop().eventList[0].gfxId.toString();
                  if(_loc5_)
                  {
                     §§push(this.polaroidImage);
                  }
               }
               §§pop().dynaLibName = §§pop().eventList[0].gfxId.toString() + "_gui_popup_events";
            }
            §§goto(addr43);
            §§push(this._data);
         }
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         for each(_loc2_ in this._data.eventList[0].listOfChallenges)
         {
            if(_loc5_ || Boolean(_loc1_))
            {
               _loc1_++;
               if(_loc6_)
               {
               }
               addr94:
               §§push(this.eventMainText);
               §§push(LocaUtils);
               §§push("rcl.citysquarequests.");
               if(_loc5_)
               {
                  §§push(§§pop() + this._data.eventList[0].localeId);
               }
               §§push("rcl.citysquarequests.");
               if(!(_loc6_ && Boolean(this)))
               {
                  §§push(§§pop() + this._data.eventList[0].localeId);
                  if(_loc5_)
                  {
                     §§push(§§pop() + ".layer.running.flavour.challenge.");
                     if(_loc6_)
                     {
                     }
                     addr130:
                     §§pop().text = §§pop().getString(§§pop(),§§pop());
                     if(!(_loc6_ && Boolean(_loc1_)))
                     {
                        §§push(this.polaroidImage);
                        §§push("running_");
                        if(!(_loc6_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop() + _loc1_);
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                     }
                     continue;
                  }
               }
               §§goto(addr130);
               §§push(§§pop() + _loc1_);
            }
            if(_loc2_.state != QuestSystemStateConst.VALID)
            {
               continue;
            }
            if(!_loc5_)
            {
               continue;
            }
            §§goto(addr94);
         }
         if(_loc5_)
         {
            this.challengeName.text = LocaUtils.getString("rcl.citysquare.popup.events","rcl.citysquare.popup.events.challenge.header");
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._timer.stop();
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr61);
         }
         this._timer.removeEventListener(TimerEvent.TIMER,this.onTick);
         if(!_loc3_)
         {
            this._timer = null;
            if(_loc2_)
            {
            }
            §§goto(addr61);
         }
         dispatchEvent(param1);
         addr61:
      }
      
      public function get data() : CitySquareDetailViewVo
      {
         return this._data;
      }
      
      private function _CitySquareEventPopup_Array1_c() : Array
      {
         return [this._CitySquareEventPopup_Group1_c()];
      }
      
      private function _CitySquareEventPopup_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.height = 340;
               if(_loc3_)
               {
                  _loc1_.top = 20;
                  if(!_loc2_)
                  {
                     _loc1_.mxmlContent = [this._CitySquareEventPopup_Group2_c(),this._CitySquareEventPopup_Group8_c(),this._CitySquareEventPopup_Group11_i()];
                     if(_loc3_)
                     {
                     }
                  }
                  addr75:
                  _loc1_.document = this;
               }
               §§goto(addr78);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr75);
            }
         }
         addr78:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.right = 10;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.top = 60;
               if(_loc2_)
               {
               }
            }
            addr76:
            _loc1_.document = this;
            §§goto(addr79);
         }
         _loc1_.mxmlContent = [this._CitySquareEventPopup_Group3_c(),this._CitySquareEventPopup_BriskImageDynaLib3_c(),this._CitySquareEventPopup_Group4_c(),this._CitySquareEventPopup_Group5_c(),this._CitySquareEventPopup_VGroup1_c(),this._CitySquareEventPopup_MultistateButton1_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc2_)
               {
               }
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _CitySquareEventPopup_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.bottom = -50;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._CitySquareEventPopup_BriskImageDynaLib1_c(),this._CitySquareEventPopup_StepMarkerBarComponent1_i(),this._CitySquareEventPopup_BriskImageDynaLib2_c()];
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               addr74:
               _loc1_.document = this;
            }
            §§goto(addr77);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr74);
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaBmpSourceName = "challengeProgress_bg";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_popup_citysquare_general";
               if(_loc2_)
               {
               }
               addr64:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
               }
            }
            §§goto(addr64);
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_StepMarkerBarComponent1_i() : StepMarkerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StepMarkerBarComponent = new StepMarkerBarComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 88;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.id = "challengeProgress";
                     if(!(_loc3_ && Boolean(this)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(_loc1_))
                           {
                           }
                        }
                        addr88:
                        this.challengeProgress = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr88);
               }
            }
            BindingManager.executeBindings(this,"challengeProgress",this.challengeProgress);
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "sparkle";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_residentialPopup";
               if(_loc3_)
               {
                  _loc1_.left = 5;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr69:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     addr79:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.top = 10;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr69);
            }
            §§goto(addr79);
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "quadrillepaper_quer";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popup_citysquare_general";
               if(_loc2_ || _loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.top = 70;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.bottom = 45;
         if(_loc2_)
         {
            _loc1_.left = -3;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._CitySquareEventPopup_BriskMCDynaLib1_c()];
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr68:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr63);
         }
         _loc1_.dynaMCSourceName = "stickytape_left";
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr63:
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  addr68:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr81);
               }
               _loc1_.document = this;
               addr81:
               return _loc1_;
            }
         }
         §§goto(addr68);
      }
      
      private function _CitySquareEventPopup_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.top = 70;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.bottom = 45;
               if(!_loc3_)
               {
                  _loc1_.right = -3;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.mxmlContent = [this._CitySquareEventPopup_BriskMCDynaLib2_c()];
                     if(_loc2_)
                     {
                     }
                     addr70:
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr70);
            }
         }
         addr73:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_BriskMCDynaLib2_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaMCSourceName = "stickytape_right";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  addr78:
                  _loc1_.document = this;
               }
               §§goto(addr81);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr78);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.left = 20;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr87);
         }
         _loc1_.top = 22;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.gap = 1;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._CitySquareEventPopup_Group6_c(),this._CitySquareEventPopup_Group7_c(),this._CitySquareEventPopup_VGroup2_c()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr87);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr87);
         }
         _loc1_.document = this;
         addr87:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._CitySquareEventPopup_HGroup1_c(),this._CitySquareEventPopup_LocaLabel1_i()];
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr70);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr70);
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr108);
         }
         _loc1_.width = 470;
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.height = 28;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.mxmlContent = [this._CitySquareEventPopup_BriskImageDynaLib4_c(),this._CitySquareEventPopup_BriskImageDynaLib5_c(),this._CitySquareEventPopup_BriskImageDynaLib6_c()];
                     if(_loc3_)
                     {
                     }
                     addr105:
                     _loc1_.document = this;
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr105);
               }
            }
         }
         addr108:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
            }
            §§goto(addr54);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
         if(!(_loc2_ && Boolean(this)))
         {
            addr54:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr59:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
            }
            §§goto(addr48);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
         if(_loc2_ || _loc3_)
         {
            addr48:
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr61);
            }
            _loc1_.document = this;
            §§goto(addr61);
         }
         addr61:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc2_)
               {
               }
            }
            §§goto(addr45);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr45:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.maxHeight = 85;
               if(!_loc3_)
               {
                  _loc1_.maxWidth = 440;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr103);
               }
               §§goto(addr88);
            }
            addr76:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr88:
                  _loc1_.document = this;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr98:
                     this.challengeName = _loc1_;
                     if(!_loc3_)
                     {
                        §§goto(addr103);
                     }
                  }
               }
               §§goto(addr103);
            }
            §§goto(addr98);
         }
         _loc1_.styleName = "eventName";
         if(!_loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.id = "challengeName";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr98);
               }
               §§goto(addr88);
            }
            addr103:
            BindingManager.executeBindings(this,"challengeName",this.challengeName);
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _CitySquareEventPopup_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 10;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
            }
            §§goto(addr46);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.gap = 10;
            if(_loc3_)
            {
            }
            §§goto(addr87);
         }
         addr46:
         _loc1_.width = 470;
         if(_loc2_)
         {
            _loc1_.paddingRight = 10;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr77);
         }
         _loc1_.mxmlContent = [this._CitySquareEventPopup_ChallengeBarComponent1_i(),this._CitySquareEventPopup_ChallengeBarComponent2_i()];
         if(!_loc3_)
         {
            §§goto(addr77);
         }
         addr77:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr87:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_ChallengeBarComponent1_i() : ChallengeBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ChallengeBarComponent = new ChallengeBarComponent();
         if(!_loc2_)
         {
            _loc1_.width = 430;
            if(_loc3_)
            {
               _loc1_.visible = true;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.includeInLayout = true;
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.id = "barOne";
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                           addr89:
                           BindingManager.executeBindings(this,"barOne",this.barOne);
                        }
                     }
                  }
               }
               §§goto(addr95);
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         if(_loc3_)
         {
            addr79:
            this.barOne = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr89);
            }
            addr95:
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _CitySquareEventPopup_ChallengeBarComponent2_i() : ChallengeBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ChallengeBarComponent = new ChallengeBarComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 430;
            if(!_loc2_)
            {
               _loc1_.visible = false;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            _loc1_.includeInLayout = false;
            if(!_loc2_)
            {
               _loc1_.id = "barTwo";
               if(_loc2_ && Boolean(this))
               {
               }
            }
            addr89:
            BindingManager.executeBindings(this,"barTwo",this.barTwo);
            §§goto(addr95);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               addr95:
               return _loc1_;
            }
            §§goto(addr89);
         }
         this.barTwo = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
         }
         §§goto(addr89);
      }
      
      private function _CitySquareEventPopup_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || _loc3_)
         {
            _loc1_.bottom = 10;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.width = 207;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.focusEnabled = false;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.tabFocusEnabled = false;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        addr91:
                        _loc1_.document = this;
                        if(!(_loc3_ && _loc2_))
                        {
                           addr108:
                           this.eventButton = _loc1_;
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
               _loc1_.id = "eventButton";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        §§goto(addr91);
                     }
                  }
                  §§goto(addr108);
               }
            }
            §§goto(addr124);
         }
         BindingManager.executeBindings(this,"eventButton",this.eventButton);
         addr124:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_Group8_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.left = 0;
            if(!_loc3_)
            {
               _loc1_.top = 38;
               if(_loc3_)
               {
               }
               addr64:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.mxmlContent = [this._CitySquareEventPopup_StickyNoteComponent1_c(),this._CitySquareEventPopup_Group9_c(),this._CitySquareEventPopup_VGroup3_c()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr64);
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.height = 85;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.top = 243;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr81);
            }
            _loc1_.width = 185;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               §§goto(addr81);
            }
         }
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_Group9_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.top = 30;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._CitySquareEventPopup_BriskImageDynaLib7_c(),this._CitySquareEventPopup_BriskImageDynaLib8_i()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaBmpSourceName = "quest_polaroidframe";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               addr73:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.verticalCenter = 0;
            if(_loc2_)
            {
               §§goto(addr73);
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib8_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popup_events";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.horizontalCenter = -1;
               if(_loc2_)
               {
                  _loc1_.verticalCenter = -1;
                  if(!_loc3_)
                  {
                     _loc1_.id = "polaroidImage";
                     if(_loc2_ || _loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && Boolean(this))
                           {
                           }
                        }
                     }
                     addr88:
                     BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
                  }
               }
               addr83:
               this.polaroidImage = _loc1_;
               if(_loc2_)
               {
                  §§goto(addr88);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr83);
            }
            §§goto(addr88);
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.top = 268;
            if(_loc2_)
            {
            }
            §§goto(addr52);
         }
         _loc1_.mxmlContent = [this._CitySquareEventPopup_LocaLabel2_i(),this._CitySquareEventPopup_HGroup2_c()];
         if(!_loc3_)
         {
            §§goto(addr52);
         }
         addr52:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.maxHeight = 85;
         if(_loc3_)
         {
            _loc1_.styleName = "eventRuntime";
            if(_loc3_ || _loc3_)
            {
               _loc1_.verticalCenter = -2;
               if(!_loc2_)
               {
                  _loc1_.width = 190;
                  if(_loc2_)
                  {
                  }
               }
            }
            addr67:
            _loc1_.id = "eventRuntime";
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr104);
                  }
               }
            }
            this.eventRuntime = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr104);
         }
         addr104:
         BindingManager.executeBindings(this,"eventRuntime",this.eventRuntime);
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
               _loc1_.width = 167;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.mxmlContent = [this._CitySquareEventPopup_Group10_c(),this._CitySquareEventPopup_TimerBarComponent1_i()];
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr70);
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_Group10_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 17;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!_loc3_)
         {
            _loc1_.showBoostButton = false;
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.percentWidth = 85;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.revertFlow = true;
            if(_loc2_)
            {
               _loc1_.id = "timerbar";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                     §§goto(addr84);
                  }
                  §§goto(addr68);
               }
               _loc1_.document = this;
               if(_loc2_)
               {
                  addr68:
                  this.timerbar = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr84);
            }
         }
         BindingManager.executeBindings(this,"timerbar",this.timerbar);
         addr84:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_Group11_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._CitySquareEventPopup_BriskImageDynaLib9_c(),this._CitySquareEventPopup_HGroup3_c(),this._CitySquareEventPopup_BriskImageDynaLib10_i()];
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "bubbleGroup";
               if(_loc3_)
               {
               }
               addr90:
               BindingManager.executeBindings(this,"bubbleGroup",this.bubbleGroup);
               §§goto(addr96);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr96:
               return _loc1_;
            }
         }
         this.bubbleGroup = _loc1_;
         if(_loc3_ || _loc3_)
         {
         }
         §§goto(addr90);
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaBmpSourceName = "bubble_large";
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_popup_citysquare_general";
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc3_)
                  {
                     _loc1_.top = 0;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            §§goto(addr76);
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _CitySquareEventPopup_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.height = 57;
            if(_loc2_)
            {
               _loc1_.width = 650;
               if(_loc3_ && _loc3_)
               {
               }
               addr51:
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr83:
                  _loc1_.mxmlContent = [this._CitySquareEventPopup_LocaLabel3_i()];
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr83);
               }
            }
            return _loc1_;
         }
         _loc1_.top = 12;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr51);
         }
         §§goto(addr83);
      }
      
      private function _CitySquareEventPopup_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "avatarText";
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.maxDisplayedLines = 4;
            if(_loc2_)
            {
               _loc1_.id = "eventMainText";
               if(_loc2_ || Boolean(this))
               {
                  addr61:
                  if(!_loc1_.document)
                  {
                     if(!_loc3_)
                     {
                        addr73:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr94);
                  }
                  this.eventMainText = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     BindingManager.executeBindings(this,"eventMainText",this.eventMainText);
                  }
                  §§goto(addr94);
               }
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _CitySquareEventPopup_BriskImageDynaLib10_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc3_)
               {
                  _loc1_.left = 10;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.top = -15;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               _loc1_.id = "infoIcon";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               this.infoIcon = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr100);
         }
         BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
         addr100:
         return _loc1_;
      }
      
      public function ___CitySquareEventPopup_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get barOne() : ChallengeBarComponent
      {
         return this._1396253357barOne;
      }
      
      public function set barOne(param1:ChallengeBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1396253357barOne;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1396253357barOne = param1;
                  if(_loc4_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"barOne",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get barTwo() : ChallengeBarComponent
      {
         return this._1396248263barTwo;
      }
      
      public function set barTwo(param1:ChallengeBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1396248263barTwo;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1396248263barTwo = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"barTwo",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get bubbleGroup() : Group
      {
         return this._756762963bubbleGroup;
      }
      
      public function set bubbleGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._756762963bubbleGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._756762963bubbleGroup = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubbleGroup",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get challengeName() : LocaLabel
      {
         return this._812351090challengeName;
      }
      
      public function set challengeName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._812351090challengeName;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._812351090challengeName = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"challengeName",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get challengeProgress() : StepMarkerBarComponent
      {
         return this._1577357232challengeProgress;
      }
      
      public function set challengeProgress(param1:StepMarkerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1577357232challengeProgress;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"challengeProgress",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1577357232challengeProgress = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get eventButton() : MultistateButton
      {
         return this._378557844eventButton;
      }
      
      public function set eventButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._378557844eventButton;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._378557844eventButton = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventButton",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventMainText() : LocaLabel
      {
         return this._1917266112eventMainText;
      }
      
      public function set eventMainText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1917266112eventMainText;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr73);
         }
         this._1917266112eventMainText = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventMainText",_loc2_,param1));
               }
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventRuntime() : LocaLabel
      {
         return this._1835748386eventRuntime;
      }
      
      public function set eventRuntime(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1835748386eventRuntime;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1835748386eventRuntime = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventRuntime",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get infoIcon() : BriskImageDynaLib
      {
         return this._177606215infoIcon;
      }
      
      public function set infoIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._177606215infoIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._177606215infoIcon = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get polaroidImage() : BriskImageDynaLib
      {
         return this._2112922897polaroidImage;
      }
      
      public function set polaroidImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2112922897polaroidImage;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._2112922897polaroidImage = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidImage",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get timerbar() : TimerBarComponent
      {
         return this._2076478802timerbar;
      }
      
      public function set timerbar(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2076478802timerbar;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2076478802timerbar = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"timerbar",_loc2_,param1));
               }
            }
         }
      }
   }
}

