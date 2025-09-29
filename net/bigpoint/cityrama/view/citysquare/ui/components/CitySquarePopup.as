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
   import mx.collections.ArrayList;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.detailViews.QuestTextFactory;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeDetailViewVo;
   import net.bigpoint.cityrama.view.citysquare.ui.components.skins.ChallengeListSkin;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.RewardItemRenderer;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.quest.ui.skin.QuestLayerRewardSkin;
   import net.bigpoint.cityrama.view.residentialBook.ui.components.ProgressBarComponent;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class CitySquarePopup extends PaperPopupWindow implements IBindingClient
   {
      public static const START_EVENT:String = "START_EVENT";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         START_EVENT = "START_EVENT";
         if(_loc2_)
         {
         }
         §§goto(addr47);
      }
      
      private static var _skinParts:Object = {
         "moveArea":false,
         "closeButton":false,
         "controlBarGroup":false,
         "contentGroup":false,
         "backButton":false,
         "tabBar":false,
         "sideMenu":false,
         "titleDisplay":false
      };
      
      addr47:
      
      private var _756762963bubbleGroup:Group;
      
      private var _950398559comment:LocaLabel;
      
      private var _2004181219eventAvailibility:SlimProgressBarComponent;
      
      private var _31177304eventList:List;
      
      private var _31228997eventName:LocaLabel;
      
      private var _1835748386eventRuntime:LocaLabel;
      
      private var _177606215infoIcon:BriskImageDynaLib;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var _1131509414progressBar:ProgressBarComponent;
      
      private var _1412873884rewardHeader:LocaLabel;
      
      private var _1690977389rewardList:List;
      
      private var _1599251286startEventButton:MultistateButton;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CitySquareDetailViewVo;
      
      private var _dataIsDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function CitySquarePopup()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_ || _loc3_)
         {
            §§push(null);
            if(_loc4_ || _loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                  }
                  addr134:
                  §§pop().§§slot[3] = this;
                  if(_loc4_)
                  {
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc4_ || _loc2_)
                        {
                        }
                        addr269:
                        this.addEventListener("creationComplete",this.___CitySquarePopup_PaperPopupWindow1_creationComplete);
                        if(!(_loc3_ && _loc2_))
                        {
                           addr281:
                           this.addEventListener("removedFromStage",this.___CitySquarePopup_PaperPopupWindow1_removedFromStage);
                           if(_loc4_)
                           {
                           }
                           addr292:
                           loop0:
                           while(true)
                           {
                              §§push(§§newactivation());
                              loop1:
                              while(true)
                              {
                                 §§push(§§pop().§§slot[4]);
                                 loop2:
                                 while(true)
                                 {
                                    §§push(§§newactivation());
                                    while(§§pop() < §§pop().§§slot[1].length)
                                    {
                                       Binding(bindings[i]).execute();
                                       if(!(_loc4_ || Boolean(this)))
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(!_loc3_)
                                       {
                                          §§push(§§pop().§§slot[4]);
                                          if(!(_loc3_ && _loc2_))
                                          {
                                             §§push(uint(§§pop() + 1));
                                             if(_loc3_)
                                             {
                                                continue loop2;
                                             }
                                          }
                                          §§push(§§newactivation());
                                          if(!(_loc3_ && _loc1_))
                                          {
                                             §§pop().§§slot[4] = §§pop();
                                             if(!_loc4_)
                                             {
                                                break;
                                             }
                                             continue loop0;
                                          }
                                          continue;
                                       }
                                       continue loop1;
                                    }
                                    return;
                                 }
                              }
                           }
                        }
                        i = 0;
                        addr288:
                        §§goto(addr292);
                     }
                     addr186:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return CitySquarePopup[param1];
                     },bindings,watchers);
                     if(!_loc3_)
                     {
                        addr197:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc3_)
                        {
                        }
                        addr231:
                        this.styleName = "citysquare";
                        if(!(_loc3_ && _loc1_))
                        {
                           this.showBackButton = true;
                           if(_loc4_ || _loc1_)
                           {
                              this.width = 785;
                              if(_loc4_)
                              {
                                 this.height = 430;
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           §§goto(addr288);
                        }
                        §§goto(addr269);
                     }
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_)
                     {
                        §§goto(addr231);
                     }
                     §§goto(addr281);
                  }
                  §§push(§§newactivation());
                  if(_loc4_ || _loc1_)
                  {
                     addr157:
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_citysquare_ui_components_CitySquarePopupWatcherSetupUtil");
                     if(!_loc3_)
                     {
                        addr171:
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§pop().§§slot[5]["init"](null);
                           if(_loc4_)
                           {
                              §§goto(addr186);
                           }
                           §§goto(addr281);
                        }
                     }
                     §§goto(addr197);
                  }
                  §§goto(addr269);
               }
               this.mxmlContentFactory = new DeferredInstanceFromFunction(this._CitySquarePopup_Array1_c);
               if(_loc4_)
               {
                  §§goto(addr269);
               }
               §§goto(addr281);
            }
            addr47:
            §§pop().§§slot[5] = §§pop();
            if(_loc4_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!(_loc3_ && Boolean(this)))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                           super();
                           if(_loc4_ || _loc3_)
                           {
                              mx_internal::_document = this;
                              if(_loc4_ || Boolean(this))
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                    §§pop().§§slot[1] = this._CitySquarePopup_bindingsSetup();
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 addr116:
                                 §§pop().§§slot[2] = [];
                                 if(_loc4_ || Boolean(this))
                                 {
                                    §§push(§§newactivation());
                                    if(!(_loc3_ && _loc1_))
                                    {
                                       §§goto(addr134);
                                    }
                                    §§goto(addr157);
                                 }
                                 §§goto(addr197);
                              }
                           }
                           §§goto(addr269);
                        }
                        §§goto(addr197);
                     }
                     §§goto(addr171);
                  }
                  §§goto(addr281);
               }
               §§goto(addr134);
            }
            §§push(§§newactivation());
            if(_loc4_ || _loc2_)
            {
               §§goto(addr116);
            }
            §§goto(addr134);
         }
         §§goto(addr47);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            CitySquarePopup._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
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
         if(!(_loc1_ && _loc2_))
         {
            title = LocaUtils.getString("rcl.citysquare.popup.overview","rcl.citysquare.popup.overview.popupheader");
            if(!_loc1_)
            {
               this.eventRuntime.text = LocaUtils.getString("rcl.citysquare.popup.overview","rcl.citysquare.popup.overview.eventlifetime");
               if(!_loc1_)
               {
                  this.rewardHeader.text = LocaUtils.getString("rcl.citysquare.popup.overview","rcl.citysquare.popup.overview.header.reward");
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(this.startEventButton);
                     if(!(_loc1_ && _loc1_))
                     {
                        §§push("gui_popup_citysquare_general");
                        if(!(_loc1_ && Boolean(this)))
                        {
                           §§pop().libNameLeft = §§pop();
                           addr128:
                           if(_loc2_)
                           {
                              addr124:
                              §§push(this.startEventButton);
                              if(!_loc1_)
                              {
                                 §§push("button_icon_event");
                                 if(!_loc1_)
                                 {
                                    §§pop().imageNameLeft = §§pop();
                                    if(!(_loc1_ && _loc1_))
                                    {
                                       §§push(this.startEventButton);
                                       if(_loc2_ || _loc2_)
                                       {
                                          §§pop().label = LocaUtils.getString("rcl.citysquare.popup.overview","rcl.citysquare.popup.overview.button.startevent");
                                          if(_loc2_ || Boolean(this))
                                          {
                                          }
                                       }
                                       addr137:
                                       §§pop().skin.setCurrentState("down");
                                       if(_loc2_)
                                       {
                                       }
                                       §§push(this.startEventButton);
                                    }
                                 }
                              }
                              §§push("confirm");
                           }
                           §§push(this.startEventButton);
                           if(!(_loc1_ && _loc2_))
                           {
                              §§goto(addr137);
                           }
                        }
                        §§pop().styleName = §§pop();
                        if(!_loc1_)
                        {
                           §§goto(addr128);
                        }
                     }
                     addr165:
                     §§pop().addEventListener(MouseEvent.CLICK,this.handleStartEventButtonClick);
                  }
               }
               §§push(this.startEventButton);
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr124);
               }
               §§goto(addr137);
            }
            §§push(this.startEventButton);
            if(_loc2_ || Boolean(this))
            {
               §§pop().skin.setCurrentState("up");
               if(!_loc1_)
               {
                  §§goto(addr137);
               }
            }
            §§goto(addr165);
         }
      }
      
      private function handleStartEventButtonClick(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            dispatchEvent(new Event(START_EVENT));
         }
      }
      
      private function handleClose(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            dispatchEvent(param1);
         }
      }
      
      public function set data(param1:CitySquareDetailViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._data = param1;
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr37);
         }
         this._dataIsDirty = true;
         if(!_loc3_)
         {
            §§goto(addr37);
         }
         addr37:
         invalidateProperties();
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(!_loc1_)
            {
               if(this._dataIsDirty)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            this._dataIsDirty = false;
            if(_loc2_)
            {
               this.rewardList.dataProvider = this._data.eventList[0].rewardCollection;
               if(!(_loc1_ && _loc2_))
               {
                  this.checkEvents();
                  if(_loc2_)
                  {
                  }
               }
            }
            this.checkEventAssets();
         }
      }
      
      private function checkEvents() : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:EventChallengeDetailViewVo = null;
         var _loc3_:* = NaN;
         var _loc4_:* = null;
         var _loc5_:* = 0;
         var _loc6_:* = NaN;
         var _loc1_:ArrayList = new ArrayList();
         for each(_loc2_ in this._data.eventList[0].listOfChallenges)
         {
            if(!(_loc10_ && Boolean(_loc1_)))
            {
               _loc1_.addItem(_loc2_);
            }
         }
         if(!_loc10_)
         {
            this.eventList.dataProvider = _loc1_;
            if(_loc10_ && Boolean(_loc3_))
            {
            }
            §§goto(addr114);
         }
         §§push(this._data.eventList[0].fullRuntime - this._data.eventList[0].timeLeft);
         if(!_loc10_)
         {
            §§push(§§pop() / this._data.eventList[0].timeLeft);
            if(!(_loc10_ && Boolean(_loc3_)))
            {
               §§push(§§pop());
               if(_loc10_)
               {
               }
               §§goto(addr213);
            }
            _loc3_ = §§pop();
            if(!(_loc10_ && Boolean(_loc1_)))
            {
               addr114:
               §§push(this.eventAvailibility);
               if(!_loc10_)
               {
                  §§goto(addr259);
               }
               §§pop().toolTip = LocaUtils.getString("rcl.citysquare.popup.tooltips","rcl.citysquare.popup.tooltips.eventavailability");
               if(_loc9_ || Boolean(_loc1_))
               {
                  §§push(LocaUtils.getDaysFromSeconds(this._data.eventList[0].listOfChallenges[0].fullRuntime / 1000));
                  if(!(_loc10_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(_loc9_ || Boolean(_loc2_))
                     {
                     }
                     addr222:
                     addr220:
                     if(§§pop() - _loc6_ < 0)
                     {
                        if(_loc9_)
                        {
                           §§push(LocaUtils);
                           §§push("rcl.misc.timeconventions");
                           §§push("rcl.misc.timeconventions.specificDays");
                           §§push(">");
                           if(_loc9_)
                           {
                              §§push(§§pop() + _loc5_);
                           }
                           §§push(§§pop().getString(§§pop(),§§pop(),null));
                           if(!(_loc10_ && Boolean(_loc1_)))
                           {
                              §§push(§§pop());
                              if(!(_loc10_ && Boolean(_loc3_)))
                              {
                                 _loc4_ = §§pop();
                                 if(_loc9_ || Boolean(_loc1_))
                                 {
                                    addr259:
                                    §§goto(addr284);
                                 }
                              }
                              else
                              {
                                 addr273:
                                 §§push(§§pop());
                                 if(!_loc10_)
                                 {
                                    _loc4_ = §§pop();
                                    if(!(_loc10_ && Boolean(this)))
                                    {
                                       addr284:
                                       §§goto(addr304);
                                    }
                                    §§goto(addr319);
                                 }
                              }
                           }
                           addr301:
                           _loc4_ = §§pop();
                           if(!_loc10_)
                           {
                              addr304:
                              §§push(_loc3_);
                              if(!(_loc10_ && Boolean(_loc2_)))
                              {
                                 §§push(§§pop() * -1);
                              }
                              §§pop().progress = §§pop();
                              if(_loc9_ || Boolean(_loc1_))
                              {
                                 §§push(this.eventAvailibility);
                              }
                              §§push(this.progressBar);
                              if(_loc9_)
                              {
                                 §§push(_loc4_);
                                 if(!_loc10_)
                                 {
                                    §§pop().label = §§pop();
                                    addr356:
                                    if(_loc9_ || Boolean(_loc1_))
                                    {
                                       addr319:
                                       §§push(this.progressBar);
                                       if(!(_loc10_ && Boolean(_loc2_)))
                                       {
                                          §§push(LocaUtils.getString("rcl.citysquare.popup.tooltips","rcl.citysquare.popup.tooltips.overalleventruntime",[LocaUtils.getDuration(this._data.eventList[0].listOfChallenges[0].fullRuntime / 1000)]));
                                       }
                                    }
                                    §§push(this.progressBar);
                                 }
                                 §§pop().toolTip = §§pop();
                                 if(!_loc10_)
                                 {
                                    §§goto(addr356);
                                 }
                                 §§goto(addr360);
                              }
                              §§pop().progress = 1;
                              §§goto(addr360);
                           }
                        }
                        §§goto(addr356);
                     }
                     else
                     {
                        §§push(LocaUtils.getString("rcl.misc.timeconventions","rcl.misc.timeconventions.specificDays",[_loc5_]));
                        if(_loc9_ || Boolean(_loc1_))
                        {
                           §§goto(addr273);
                        }
                        §§goto(addr301);
                     }
                     §§push(§§pop());
                  }
                  _loc5_ = §§pop();
                  §§push(_loc5_);
                  if(_loc9_)
                  {
                     if(§§pop() >= 2)
                     {
                        if(!(_loc10_ && Boolean(_loc3_)))
                        {
                           addr198:
                           §§push(LocaUtils.getExactDaysFromSecond(this._data.eventList[0].listOfChallenges[0].fullRuntime / 1000));
                           if(_loc9_)
                           {
                              addr213:
                              §§push(§§pop());
                              if(!_loc10_)
                              {
                                 _loc6_ = §§pop();
                                 if(!_loc10_)
                                 {
                                    §§push(_loc5_);
                                 }
                                 §§goto(addr356);
                              }
                           }
                           §§goto(addr222);
                        }
                        §§goto(addr259);
                     }
                     else
                     {
                        §§push(LocaUtils.getDuration(this._data.eventList[0].listOfChallenges[0].fullRuntime / 1000));
                        if(_loc9_)
                        {
                           §§goto(addr222);
                        }
                     }
                     §§goto(addr301);
                  }
                  §§goto(addr220);
               }
               addr360:
               return;
            }
            §§goto(addr198);
         }
         §§goto(addr222);
      }
      
      private function checkEventAssets() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this.polaroidImage);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this._data);
               if(_loc2_)
               {
                  §§pop().dynaSWFFileName = §§pop().eventList[0].gfxId.toString();
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr68);
               }
               addr52:
               §§push(§§pop().eventList[0].gfxId.toString() + "_gui_popup_events");
               if(_loc2_)
               {
                  §§pop().dynaLibName = §§pop();
                  if(_loc2_)
                  {
                     §§push(this.polaroidImage);
                  }
                  §§goto(addr68);
               }
               §§goto(addr67);
            }
            addr66:
            addr67:
            §§pop().dynaBmpSourceName = §§pop();
            addr68:
            §§push(LocaUtils);
            §§push("rcl.citysquarequests.");
            if(_loc2_ || _loc3_)
            {
               §§push(§§pop() + this._data.eventList[0].localeId);
            }
            §§push("rcl.citysquarequests.");
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(§§pop() + this._data.eventList[0].localeId);
               if(_loc2_)
               {
                  §§push(§§pop() + ".layer.preview.flavour");
               }
            }
            §§push(§§pop().getString(§§pop(),§§pop()));
            if(_loc2_ || _loc1_)
            {
               §§push(§§pop());
            }
            var _loc1_:* = §§pop();
            if(_loc2_ || _loc1_)
            {
               this.comment.text = QuestTextFactory.replaceWildCards(_loc1_);
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr186);
            }
            §§push(this.eventName);
            §§push(LocaUtils);
            §§push("rcl.citysquarequests.");
            if(!(_loc3_ && _loc3_))
            {
               §§push(§§pop() + this._data.eventList[0].localeId);
            }
            §§push("rcl.citysquarequests.");
            if(_loc2_ || _loc1_)
            {
               §§push(§§pop() + this._data.eventList[0].localeId);
               if(!_loc3_)
               {
                  §§push(§§pop() + ".layer.name");
               }
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            addr186:
            return;
            §§push("preview");
         }
         §§push(this.polaroidImage);
         if(!_loc3_)
         {
            §§goto(addr52);
            §§push(this._data);
         }
         §§goto(addr66);
      }
      
      private function setMouse(param1:MultistateButton, param2:Boolean) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            param1.mouseChildren = param2;
            if(_loc4_)
            {
            }
            §§goto(addr29);
         }
         param1.mouseEnabled = param2;
         addr29:
      }
      
      public function get data() : CitySquareDetailViewVo
      {
         return this._data;
      }
      
      private function removedFromStageHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.startEventButton.removeEventListener(MouseEvent.CLICK,this.handleStartEventButtonClick);
         }
      }
      
      private function _CitySquarePopup_Array1_c() : Array
      {
         return [this._CitySquarePopup_Group1_c()];
      }
      
      private function _CitySquarePopup_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 340;
               if(!_loc3_)
               {
                  _loc1_.top = 20;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr72);
               }
               §§goto(addr62);
            }
         }
         _loc1_.mxmlContent = [this._CitySquarePopup_HGroup1_c(),this._CitySquarePopup_Group13_i()];
         if(_loc2_ || Boolean(this))
         {
            addr62:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr72);
               }
            }
            §§goto(addr72);
         }
         addr72:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquarePopup_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr47:
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc2_))
            {
               addr64:
               _loc1_.mxmlContent = [this._CitySquarePopup_Group2_c(),this._CitySquarePopup_Group5_c(),this._CitySquarePopup_Group8_c()];
               if(_loc3_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr75);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            _loc1_.top = 35;
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               addr75:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr80);
                  }
               }
               addr80:
               _loc1_.document = this;
               return _loc1_;
            }
            §§goto(addr47);
         }
         §§goto(addr64);
      }
      
      private function _CitySquarePopup_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.left = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._CitySquarePopup_StickyNoteComponent1_c(),this._CitySquarePopup_Group3_c(),this._CitySquarePopup_VGroup1_c()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr72);
            }
         }
         _loc1_.document = this;
         addr72:
         return _loc1_;
      }
      
      private function _CitySquarePopup_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.height = 85;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_)
         {
            _loc1_.top = 243;
            if(!_loc2_)
            {
               _loc1_.width = 185;
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         addr72:
         return _loc1_;
      }
      
      private function _CitySquarePopup_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.top = 33;
               if(_loc3_)
               {
               }
               §§goto(addr60);
            }
            _loc1_.mxmlContent = [this._CitySquarePopup_BriskImageDynaLib1_c(),this._CitySquarePopup_BriskImageDynaLib2_i()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr60);
         }
         _loc1_.document = this;
         addr60:
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaBmpSourceName = "quest_polaroidframe";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                  }
                  addr64:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr77);
               }
            }
            §§goto(addr74);
         }
         _loc1_.verticalCenter = 0;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr64);
         }
         addr74:
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.horizontalCenter = -1;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalCenter = -1;
               if(_loc2_)
               {
               }
               addr84:
               BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
            }
            _loc1_.id = "polaroidImage";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
            }
            this.polaroidImage = _loc1_;
            if(_loc3_)
            {
               §§goto(addr84);
            }
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.top = 268;
            if(_loc3_ || _loc3_)
            {
               _loc1_.mxmlContent = [this._CitySquarePopup_LocaLabel1_i(),this._CitySquarePopup_HGroup2_c()];
               if(_loc2_)
               {
               }
               §§goto(addr58);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquarePopup_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.maxHeight = 85;
               if(_loc2_)
               {
               }
               §§goto(addr124);
            }
            §§goto(addr71);
         }
         _loc1_.styleName = "eventRuntime";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.text = "NotSet";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.verticalCenter = -2;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr86);
            }
         }
         addr71:
         _loc1_.width = 190;
         if(!_loc3_)
         {
            _loc1_.id = "eventRuntime";
            if(_loc2_ || _loc2_)
            {
               addr86:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  addr118:
                  BindingManager.executeBindings(this,"eventRuntime",this.eventRuntime);
               }
            }
            this.eventRuntime = _loc1_;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr118);
            }
         }
         addr124:
         return _loc1_;
      }
      
      private function _CitySquarePopup_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.width = 167;
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._CitySquarePopup_Group4_c(),this._CitySquarePopup_BriskImageDynaLib3_c(),this._CitySquarePopup_ProgressBarComponent1_i()];
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _CitySquarePopup_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.width = 20;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr44);
         }
         _loc1_.document = this;
         addr44:
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "timer_clock";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr87);
            }
         }
         _loc1_.width = 25;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.height = 25;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr84:
               _loc1_.document = this;
               §§goto(addr87);
            }
         }
         addr87:
         return _loc1_;
      }
      
      private function _CitySquarePopup_ProgressBarComponent1_i() : ProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ProgressBarComponent = new ProgressBarComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.progress = 0.5;
            if(_loc3_ || _loc3_)
            {
               _loc1_.id = "progressBar";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
                  this.progressBar = _loc1_;
                  if(!_loc2_)
                  {
                     BindingManager.executeBindings(this,"progressBar",this.progressBar);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
            }
            §§goto(addr80);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr70);
         }
         _loc1_.mxmlContent = [this._CitySquarePopup_BriskImageDynaLib4_c(),this._CitySquarePopup_Group6_c(),this._CitySquarePopup_Group7_c()];
         if(!_loc2_)
         {
            addr70:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr80);
               }
            }
            §§goto(addr80);
         }
         addr80:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "quadrillepaper_breit";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr87);
         }
         _loc1_.dynaLibName = "gui_popup_citysquare_general";
         if(_loc3_ || _loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_ && _loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr87:
         return _loc1_;
      }
      
      private function _CitySquarePopup_Group6_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.top = 51;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr75);
         }
         _loc1_.mxmlContent = [this._CitySquarePopup_HGroup3_c(),this._CitySquarePopup_LocaLabel2_i()];
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr75);
         }
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _CitySquarePopup_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.width = 280;
               if(!_loc3_)
               {
                  _loc1_.verticalCenter = -2;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr102);
               }
               §§goto(addr89);
            }
            §§goto(addr61);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               addr61:
               _loc1_.height = 40;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._CitySquarePopup_BriskImageDynaLib5_c(),this._CitySquarePopup_BriskImageDynaLib6_c(),this._CitySquarePopup_BriskImageDynaLib7_c()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr99);
               }
               addr89:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr99:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr102);
            }
         }
         addr102:
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.height = 40;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr71);
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               addr68:
               _loc1_.document = this;
               §§goto(addr71);
            }
         }
         addr71:
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr83);
         }
         _loc1_.height = 40;
         if(!_loc3_)
         {
            §§goto(addr73);
         }
         addr73:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               addr83:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.height = 40;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || _loc3_)
            {
               _loc1_.maxHeight = 40;
               if(_loc3_ || _loc2_)
               {
               }
            }
            _loc1_.styleName = "eventName";
            if(!_loc2_)
            {
               _loc1_.text = "NotSet";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr109);
            }
            §§goto(addr99);
         }
         _loc1_.verticalCenter = 0;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "eventName";
               if(_loc3_)
               {
                  addr99:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        addr104:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr114);
                  }
                  addr109:
                  this.eventName = _loc1_;
                  if(_loc3_)
                  {
                     addr114:
                     BindingManager.executeBindings(this,"eventName",this.eventName);
                  }
                  return _loc1_;
               }
            }
            §§goto(addr114);
         }
         §§goto(addr104);
      }
      
      private function _CitySquarePopup_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.top = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.percentHeight = 100;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.mxmlContent = [this._CitySquarePopup_List1_i()];
                     if(!(_loc2_ && Boolean(_loc1_)))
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
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _CitySquarePopup_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!_loc3_)
         {
            _loc1_.itemRenderer = this._CitySquarePopup_ClassFactory1_c();
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(!_loc3_)
                  {
                     _loc1_.setStyle("skinClass",ChallengeListSkin);
                     if(_loc2_)
                     {
                     }
                  }
                  addr75:
                  this.eventList = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"eventList",this.eventList);
            }
            _loc1_.id = "eventList";
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr75);
            }
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr75);
            }
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = ChallangeItemRenderer;
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_Group8_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._CitySquarePopup_VGroup2_c()];
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr43);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr43);
            }
         }
         addr43:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquarePopup_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.paddingTop = 25;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.gap = 1;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.paddingLeft = -3;
                  if(_loc2_)
                  {
                  }
                  addr82:
                  _loc1_.document = this;
               }
               _loc1_.mxmlContent = [this._CitySquarePopup_Group9_c(),this._CitySquarePopup_Group12_c(),this._CitySquarePopup_SlimProgressBarComponent1_i(),this._CitySquarePopup_MultistateButton1_i()];
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr82);
            }
            §§goto(addr85);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr82);
            }
         }
         addr85:
         return _loc1_;
      }
      
      private function _CitySquarePopup_Group9_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 209;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._CitySquarePopup_BriskImageDynaLib8_c(),this._CitySquarePopup_Group10_c(),this._CitySquarePopup_VGroup4_c(),this._CitySquarePopup_UiInfolayerAlignmentLine1_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr66);
            }
         }
         addr66:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "reward_postit_blue_previewlayer";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         addr67:
         return _loc1_;
      }
      
      private function _CitySquarePopup_Group10_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._CitySquarePopup_Group11_c()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr42);
            }
         }
         _loc1_.document = this;
         addr42:
         return _loc1_;
      }
      
      private function _CitySquarePopup_Group11_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 188;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.top = 26;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.left = 11;
                  if(!_loc2_)
                  {
                     _loc1_.height = 39;
                     if(_loc2_)
                     {
                     }
                  }
                  addr95:
                  _loc1_.document = this;
               }
               addr85:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr95);
                  }
               }
            }
            §§goto(addr98);
         }
         _loc1_.mxmlContent = [this._CitySquarePopup_HGroup4_c(),this._CitySquarePopup_BriskImageDynaLib12_c(),this._CitySquarePopup_VGroup3_c()];
         if(_loc3_ || _loc2_)
         {
            §§goto(addr85);
         }
         addr98:
         return _loc1_;
      }
      
      private function _CitySquarePopup_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.gap = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_)
                  {
                  }
                  _loc1_.mxmlContent = [this._CitySquarePopup_BriskImageDynaLib9_c(),this._CitySquarePopup_BriskImageDynaLib10_c(),this._CitySquarePopup_BriskImageDynaLib11_c()];
                  addr61:
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr92);
               }
            }
            §§goto(addr84);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_)
         {
            §§goto(addr61);
         }
         addr84:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr92:
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_left";
               if(_loc3_)
               {
               }
               addr59:
               _loc1_.document = this;
            }
            _loc1_.height = 39;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr59);
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_middle";
               if(_loc2_)
               {
               }
               _loc1_.height = 39;
               addr41:
               if(_loc2_ || _loc3_)
               {
                  addr58:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               §§goto(addr41);
            }
            §§goto(addr58);
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib11_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "quest_blueheadline_right";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr77);
            }
            §§goto(addr69);
         }
         _loc1_.height = 39;
         if(_loc3_ || _loc2_)
         {
            addr69:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr77);
         }
         addr77:
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib12_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(!_loc3_)
               {
                  _loc1_.left = -3;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr81);
            }
            §§goto(addr68);
         }
         _loc1_.top = -11;
         if(!_loc3_)
         {
            addr68:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr81);
         }
         addr81:
         return _loc1_;
      }
      
      private function _CitySquarePopup_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_ || _loc2_)
                     {
                     }
                     addr91:
                     _loc1_.document = this;
                  }
                  addr86:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr91);
                     }
                  }
               }
            }
            §§goto(addr94);
         }
         _loc1_.mxmlContent = [this._CitySquarePopup_LocaLabel3_i()];
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr86);
         }
         addr94:
         return _loc1_;
      }
      
      private function _CitySquarePopup_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 80;
            if(!_loc2_)
            {
               _loc1_.styleName = "rewardHeader";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.maxDisplayedLines = 2;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.id = "rewardHeader";
                     if(!(_loc2_ && _loc2_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              _loc1_.document = this;
                              if(_loc3_)
                              {
                              }
                              addr94:
                              BindingManager.executeBindings(this,"rewardHeader",this.rewardHeader);
                           }
                        }
                     }
                  }
               }
            }
            this.rewardHeader = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr94);
            }
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.paddingTop = 80;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  §§goto(addr68);
               }
            }
            §§goto(addr80);
         }
         addr68:
         _loc1_.mxmlContent = [this._CitySquarePopup_List2_i()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr80:
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_List2_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_)
         {
            _loc1_.itemRenderer = this._CitySquarePopup_ClassFactory2_c();
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.setStyle("skinClass",QuestLayerRewardSkin);
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "rewardList";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     addr70:
                     this.rewardList = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                     §§goto(addr70);
                  }
               }
            }
            §§goto(addr81);
         }
         BindingManager.executeBindings(this,"rewardList",this.rewardList);
         addr81:
         return _loc1_;
      }
      
      private function _CitySquarePopup_ClassFactory2_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.generator = RewardItemRenderer;
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.left = 0;
            if(!_loc2_)
            {
               _loc1_.top = 80;
               if(_loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr84);
               }
               _loc1_.lineId = 0;
               if(_loc3_)
               {
                  _loc1_.id = "uiInfolayerAlignmentLine";
                  if(!(_loc2_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§goto(addr84);
                        }
                     }
                  }
               }
               addr84:
               _loc1_.document = this;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr99);
            }
         }
         this.uiInfolayerAlignmentLine = _loc1_;
         if(!_loc2_)
         {
            addr99:
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _CitySquarePopup_Group12_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 5;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr39);
            }
         }
         _loc1_.document = this;
         addr39:
         return _loc1_;
      }
      
      private function _CitySquarePopup_SlimProgressBarComponent1_i() : SlimProgressBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SlimProgressBarComponent = new SlimProgressBarComponent();
         if(_loc3_)
         {
            _loc1_.styleName = "eventOverallTime";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.revertProgress = true;
               if(!_loc2_)
               {
                  _loc1_.id = "eventAvailibility";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr64);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr64:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr79);
               }
            }
         }
         this.eventAvailibility = _loc1_;
         if(_loc3_)
         {
            addr79:
            BindingManager.executeBindings(this,"eventAvailibility",this.eventAvailibility);
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _CitySquarePopup_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_)
         {
            _loc1_.width = 207;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               addr89:
               this.startEventButton = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr105);
            }
            _loc1_.tabFocusEnabled = false;
            if(_loc3_)
            {
               _loc1_.id = "startEventButton";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr105);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               addr105:
               return _loc1_;
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"startEventButton",this.startEventButton);
         §§goto(addr89);
      }
      
      private function _CitySquarePopup_Group13_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._CitySquarePopup_BriskImageDynaLib13_c(),this._CitySquarePopup_LocaLabel4_i(),this._CitySquarePopup_BriskImageDynaLib14_i()];
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "bubbleGroup";
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && _loc2_)
                        {
                        }
                     }
                  }
                  this.bubbleGroup = _loc1_;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr90);
            }
         }
         BindingManager.executeBindings(this,"bubbleGroup",this.bubbleGroup);
         addr90:
         return _loc1_;
      }
      
      private function _CitySquarePopup_BriskImageDynaLib13_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "bubble_large";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_popup_citysquare_general";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr69:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.top = 0;
               if(!_loc2_)
               {
                  §§goto(addr69);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquarePopup_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.maxHeight = 50;
            if(_loc2_)
            {
               _loc1_.maxWidth = 660;
               if(_loc3_ && Boolean(this))
               {
               }
               addr118:
               BindingManager.executeBindings(this,"comment",this.comment);
               §§goto(addr124);
            }
            addr108:
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr113);
            }
            §§goto(addr118);
         }
         _loc1_.styleName = "avatarText";
         if(_loc2_ || _loc3_)
         {
            _loc1_.text = "dev";
            if(!_loc3_)
            {
               _loc1_.verticalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.percentWidth = 100;
                     if(!_loc3_)
                     {
                        _loc1_.percentHeight = 100;
                        if(_loc3_ && _loc3_)
                        {
                        }
                        §§goto(addr108);
                     }
                     §§goto(addr113);
                  }
               }
               §§goto(addr103);
            }
            _loc1_.id = "comment";
            if(_loc2_)
            {
               addr103:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr108);
                  }
               }
               addr113:
               this.comment = _loc1_;
               if(_loc2_)
               {
               }
               addr124:
               return _loc1_;
            }
         }
         §§goto(addr118);
      }
      
      private function _CitySquarePopup_BriskImageDynaLib14_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.left = 10;
                  if(!_loc2_)
                  {
                     _loc1_.top = -15;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.id = "infoIcon";
                        if(_loc3_ || _loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                              }
                           }
                           addr94:
                           this.infoIcon = _loc1_;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr94);
                  }
               }
            }
            §§goto(addr110);
         }
         BindingManager.executeBindings(this,"infoIcon",this.infoIcon);
         addr110:
         return _loc1_;
      }
      
      public function ___CitySquarePopup_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.handleCreationComplete();
         }
      }
      
      public function ___CitySquarePopup_PaperPopupWindow1_removedFromStage(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.removedFromStageHandler(param1);
         }
      }
      
      private function _CitySquarePopup_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§pop().§§slot[1] = [];
            if(!(_loc2_ && _loc3_))
            {
               §§push(§§newactivation());
               if(_loc2_ && _loc2_)
               {
               }
               addr71:
               return §§pop().§§slot[1];
               addr70:
            }
            addr69:
            §§goto(addr70);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_)
         {
            §§pop()[0] = new Binding(this,function():uint
            {
               return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
            },null,"uiInfolayerAlignmentLine.alignment");
            §§goto(addr69);
         }
         §§goto(addr71);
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._756762963bubbleGroup = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bubbleGroup",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get comment() : LocaLabel
      {
         return this._950398559comment;
      }
      
      public function set comment(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._950398559comment;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr68);
         }
         this._950398559comment = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"comment",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventAvailibility() : SlimProgressBarComponent
      {
         return this._2004181219eventAvailibility;
      }
      
      public function set eventAvailibility(param1:SlimProgressBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2004181219eventAvailibility;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._2004181219eventAvailibility = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventAvailibility",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventList() : List
      {
         return this._31177304eventList;
      }
      
      public function set eventList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._31177304eventList;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._31177304eventList = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventList",_loc2_,param1));
            }
         }
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get eventName() : LocaLabel
      {
         return this._31228997eventName;
      }
      
      public function set eventName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._31228997eventName;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._31228997eventName = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && Boolean(_loc2_)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventName",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1835748386eventRuntime = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"eventRuntime",_loc2_,param1));
         addr63:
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
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._177606215infoIcon = param1;
                  if(_loc4_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoIcon",_loc2_,param1));
               }
            }
         }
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._2112922897polaroidImage = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidImage",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get progressBar() : ProgressBarComponent
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:ProgressBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1131509414progressBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1131509414progressBar = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardHeader() : LocaLabel
      {
         return this._1412873884rewardHeader;
      }
      
      public function set rewardHeader(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1412873884rewardHeader;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1412873884rewardHeader = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardHeader",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardList() : List
      {
         return this._1690977389rewardList;
      }
      
      public function set rewardList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1690977389rewardList;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1690977389rewardList = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardList",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get startEventButton() : MultistateButton
      {
         return this._1599251286startEventButton;
      }
      
      public function set startEventButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1599251286startEventButton;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
            }
            §§goto(addr78);
         }
         this._1599251286startEventButton = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"startEventButton",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
   }
}

