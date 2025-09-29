package net.bigpoint.cityrama.view.miniLayer.ui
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
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.constants.quest.QuestSystemStateConst;
   import net.bigpoint.cityrama.model.detailViews.vo.CitySquareDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   import net.bigpoint.cityrama.model.detailViews.vo.EventChallengeDetailViewVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MiniLayerWindow;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.RewardItemRenderer;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.quest.ui.skin.QuestLayerRewardSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class CitySquareRewardMiniLayer extends MiniLayerWindow implements IBindingClient
   {
      public static const OK_CLICKED:String = "OK_CLICKED";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         OK_CLICKED = "OK_CLICKED";
         if(!(_loc1_ && _loc2_))
         {
            _skinParts = {
               "moveArea":false,
               "sparkle":false,
               "closeButton":false,
               "controlBarGroup":false,
               "attentionSign":false,
               "contentGroup":false,
               "titleDisplay":false
            };
         }
      }
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1641788370okButton:MultistateButton;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var _1690977389rewardList:List;
      
      private var _2086222678stateIcon:BriskImageDynaLib;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:CitySquareDetailViewVo;
      
      private var _dataIsDirty:Boolean;
      
      private var _success:Boolean;
      
      private var _upsell:Boolean;
      
      private var _currentChallengeId:Number;
      
      private var _drops:Vector.<DropInfoVo>;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function CitySquareRewardMiniLayer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc3_))
         {
            §§push(null);
            if(_loc4_ || _loc2_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc3_)
               {
                  addr124:
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[3] = this;
                  if(_loc4_ || Boolean(this))
                  {
                     addr134:
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc4_)
                        {
                        }
                     }
                     addr186:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return CitySquareRewardMiniLayer[param1];
                     },bindings,watchers);
                     if(_loc4_ || _loc2_)
                     {
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                     addr224:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_)
                     {
                     }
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
                                 if(_loc3_ && _loc3_)
                                 {
                                    break;
                                 }
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§push(§§pop().§§slot[4]);
                                    if(_loc4_)
                                    {
                                       §§push(uint(§§pop() + 1));
                                       if(_loc3_)
                                       {
                                          continue loop2;
                                       }
                                    }
                                    §§push(§§newactivation());
                                    if(_loc4_)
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
                  addr139:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc1_)
                  {
                     addr154:
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_ui_CitySquareRewardMiniLayerWatcherSetupUtil");
                     if(!_loc3_)
                     {
                        §§push(§§newactivation());
                        if(!(_loc3_ && Boolean(this)))
                        {
                           §§pop().§§slot[5]["init"](null);
                           if(_loc4_ || _loc2_)
                           {
                           }
                           §§goto(addr186);
                        }
                     }
                     addr259:
                     §§push(§§newactivation());
                  }
                  §§pop().§§slot[4] = 0;
                  §§goto(addr186);
               }
               this.showAttentionSign = false;
               if(_loc4_ || Boolean(this))
               {
                  this.mxmlContentFactory = new DeferredInstanceFromFunction(this._CitySquareRewardMiniLayer_Array1_c);
                  if(_loc4_)
                  {
                     §§goto(addr259);
                  }
               }
               §§goto(addr186);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || _loc1_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc1_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_ || Boolean(this))
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                        }
                        §§goto(addr139);
                     }
                     addr108:
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc4_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_ || _loc3_)
                           {
                           }
                           §§goto(addr124);
                        }
                        §§goto(addr186);
                     }
                     §§goto(addr154);
                  }
                  §§goto(addr134);
               }
               §§goto(addr224);
            }
            super();
            if(!_loc3_)
            {
               mx_internal::_document = this;
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  §§goto(addr154);
               }
               §§goto(addr134);
            }
            §§goto(addr154);
         }
         §§pop().§§slot[1] = this._CitySquareRewardMiniLayer_bindingsSetup();
         if(!_loc3_)
         {
            §§goto(addr108);
         }
         §§goto(addr134);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            CitySquareRewardMiniLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr44);
         }
         this.__moduleFactoryInitialized = true;
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      public function set successState(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || param1)
         {
            this._success = param1;
            if(_loc2_)
            {
               invalidateProperties();
            }
         }
      }
      
      public function set upsellState(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._upsell = param1;
         }
      }
      
      public function set data(param1:CitySquareDetailViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._data = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr42);
         }
         this._dataIsDirty = true;
         if(_loc2_)
         {
            §§goto(addr42);
         }
         addr42:
         invalidateProperties();
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = null;
         if(!_loc2_)
         {
            super.commitProperties();
            if(_loc3_ || Boolean(_loc1_))
            {
               §§push(this._dataIsDirty);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr61:
                     §§push(this._success);
                     if(_loc3_)
                     {
                     }
                     addr235:
                     if(!§§pop())
                     {
                        if(_loc3_ || _loc2_)
                        {
                           §§push(LocaUtils);
                           §§push("rcl.citysquarequests.");
                           if(!_loc2_)
                           {
                              §§push(§§pop() + this._data.eventList[0].localeId);
                           }
                           §§push("rcl.citysquarequests.");
                           if(!_loc2_)
                           {
                              addr297:
                              addr373:
                              §§push(this._data);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§push(§§pop() + §§pop().eventList[0].localeId);
                                 if(_loc3_)
                                 {
                                 }
                                 addr289:
                                 §§push(this._data);
                              }
                              §§push(§§pop().getString(§§pop(),§§pop() + §§pop().eventList[0].currentRewardStage.toString()));
                              if(_loc3_)
                              {
                                 §§push(§§pop());
                                 if(!_loc3_)
                                 {
                                    addr349:
                                    §§push(§§pop());
                                 }
                              }
                              _loc1_ = §§pop();
                              if(_loc3_)
                              {
                                 §§push(this.polaroidImage);
                                 if(!_loc2_)
                                 {
                                    addr310:
                                    §§push("success_");
                                    if(_loc3_)
                                    {
                                       addr472:
                                       §§push(this._data);
                                       if(!_loc2_)
                                       {
                                          §§push(§§pop() + §§pop().eventList[0].currentRewardStage);
                                          if(_loc3_ || Boolean(this))
                                          {
                                          }
                                          addr465:
                                          §§push(this._data);
                                       }
                                       §§pop().dynaBmpSourceName = §§pop() + §§pop().eventList[0].currentRewardStage;
                                       if(!_loc2_)
                                       {
                                          addr475:
                                          §§push(this.okButton);
                                          if(!_loc2_)
                                          {
                                             addr483:
                                             §§pop().label = LocaUtils.getString("rcl.citysquare.popup.mini.failure","rcl.citysquare.popup.mini.failure.button");
                                             addr479:
                                             if(_loc2_)
                                             {
                                             }
                                             addr520:
                                             this.okButton.skin.setCurrentState("up");
                                             addr518:
                                          }
                                          §§pop().styleName = "";
                                          if(_loc3_)
                                          {
                                          }
                                          §§goto(addr518);
                                       }
                                       §§push(this.okButton);
                                       if(!_loc2_)
                                       {
                                          addr513:
                                          §§pop().skin.setCurrentState("down");
                                          if(_loc3_)
                                          {
                                             §§goto(addr518);
                                          }
                                       }
                                       §§goto(addr520);
                                    }
                                    §§pop().dynaBmpSourceName = §§pop();
                                    if(_loc2_ && _loc3_)
                                    {
                                    }
                                    addr411:
                                    §§push(this.polaroidImage);
                                    if(!_loc2_)
                                    {
                                       §§push(this._data);
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          §§pop().dynaSWFFileName = §§pop().eventList[0].gfxId.toString();
                                          if(!_loc2_)
                                          {
                                             addr432:
                                             §§push(this.polaroidImage);
                                             if(_loc2_)
                                             {
                                             }
                                             addr462:
                                             §§push("fail_");
                                             if(_loc3_)
                                             {
                                                §§goto(addr465);
                                             }
                                             §§goto(addr472);
                                          }
                                          §§goto(addr475);
                                       }
                                       addr438:
                                       §§push(§§pop().eventList[0].gfxId.toString() + "_gui_popup_events");
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          addr452:
                                          §§pop().dynaLibName = §§pop();
                                          if(_loc3_ || Boolean(_loc1_))
                                          {
                                             §§goto(addr462);
                                             §§push(this.polaroidImage);
                                          }
                                       }
                                       §§goto(addr472);
                                    }
                                 }
                                 addr436:
                                 §§goto(addr438);
                                 §§push(this._data);
                              }
                              §§push(this.flavourText);
                              if(!_loc2_)
                              {
                                 §§push(_loc1_);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§pop().text = §§pop();
                                    if(_loc2_ && _loc3_)
                                    {
                                       §§goto(addr520);
                                    }
                                    else
                                    {
                                       addr393:
                                    }
                                 }
                                 §§goto(addr520);
                              }
                              else
                              {
                                 addr404:
                                 §§push(LocaUtils.getString("rcl.citysquare.popup.mini.failure","rcl.citysquare.popup.mini.failure.flavor"));
                              }
                              §§pop().text = §§pop();
                              if(!_loc2_)
                              {
                                 §§goto(addr411);
                              }
                              §§goto(addr432);
                           }
                           §§push(§§pop() + ".layer.success.flavour.challenge.");
                           if(_loc3_ || _loc3_)
                           {
                              §§goto(addr289);
                           }
                           §§goto(addr297);
                        }
                        addr486:
                        §§push(this.okButton);
                        if(_loc3_)
                        {
                           addr491:
                           §§pop().showSparkle = false;
                           if(!_loc2_)
                           {
                              addr501:
                              §§push(this.okButton);
                              if(!_loc2_)
                              {
                                 §§goto(addr475);
                              }
                           }
                        }
                        §§goto(addr513);
                     }
                     else
                     {
                        §§push(LocaUtils.getString("rcl.citysquarequests.8016000","rcl.citysquarequests.8016000.layer.success.flavour.upselling"));
                        if(!(_loc2_ && _loc3_))
                        {
                           §§goto(addr349);
                        }
                     }
                     _loc1_ = §§pop();
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        addr358:
                        §§push(this.polaroidImage);
                        if(!_loc2_)
                        {
                           §§push("success_1");
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§pop().dynaBmpSourceName = §§pop();
                              if(_loc3_)
                              {
                                 §§goto(addr373);
                              }
                              §§goto(addr432);
                           }
                           §§goto(addr452);
                        }
                        §§goto(addr432);
                     }
                     §§goto(addr486);
                  }
               }
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     title = LocaUtils.getString("rcl.citysquare.popup.mini.success","rcl.citysquare.popup.mini.success.header");
                     if(_loc3_ || _loc3_)
                     {
                        §§push(this.okButton);
                        if(_loc3_ || _loc3_)
                        {
                           §§push(LocaUtils.getString("rcl.citysquare.popup.mini.success","rcl.citysquare.popup.mini.success.button.collect"));
                           if(!(_loc2_ && Boolean(_loc1_)))
                           {
                              §§pop().label = §§pop();
                              if(_loc3_ || Boolean(this))
                              {
                                 §§push(this.okButton);
                                 if(_loc3_)
                                 {
                                    §§push("confirm");
                                    if(!_loc2_)
                                    {
                                       §§pop().styleName = §§pop();
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          addr124:
                                          §§push(this.okButton);
                                          if(_loc2_ && _loc2_)
                                          {
                                          }
                                          §§goto(addr479);
                                       }
                                       §§goto(addr501);
                                    }
                                    §§goto(addr475);
                                 }
                                 §§pop().skin.setCurrentState("down");
                                 if(_loc3_)
                                 {
                                 }
                                 addr177:
                                 §§push(this.polaroidImage);
                                 if(!(_loc2_ && Boolean(this)))
                                 {
                                    §§push(this._data);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§pop().dynaSWFFileName = §§pop().eventList[0].gfxId.toString();
                                       if(_loc3_)
                                       {
                                          §§push(this.polaroidImage);
                                          if(_loc3_ || Boolean(this))
                                          {
                                             §§push(this._data);
                                             if(_loc2_)
                                             {
                                             }
                                             §§goto(addr438);
                                          }
                                          §§goto(addr436);
                                       }
                                       §§goto(addr486);
                                    }
                                    §§push(§§pop().eventList[0].gfxId.toString() + "_gui_popup_events");
                                    if(!_loc2_)
                                    {
                                       §§pop().dynaLibName = §§pop();
                                       if(_loc2_ && _loc2_)
                                       {
                                       }
                                    }
                                    §§goto(addr452);
                                 }
                                 §§goto(addr310);
                              }
                              addr233:
                              §§goto(addr235);
                              §§push(this._upsell);
                           }
                           §§goto(addr483);
                        }
                        §§goto(addr513);
                     }
                     §§push(this.okButton);
                     if(!(_loc2_ && _loc3_))
                     {
                        §§pop().skin.setCurrentState("up");
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           §§push(this.okButton);
                           if(_loc3_)
                           {
                           }
                           §§goto(addr475);
                        }
                        §§goto(addr233);
                     }
                     §§push(true);
                     if(_loc3_ || Boolean(this))
                     {
                        §§pop().showSparkle = §§pop();
                        if(!(_loc2_ && _loc3_))
                        {
                           §§goto(addr177);
                        }
                        §§goto(addr432);
                     }
                     §§goto(addr491);
                  }
                  §§goto(addr358);
               }
               else
               {
                  title = LocaUtils.getString("rcl.citysquare.popup.mini.failure","rcl.citysquare.popup.mini.failure.header");
                  if(!_loc2_)
                  {
                     addr402:
                     §§goto(addr404);
                     §§push(this.flavourText);
                  }
               }
               §§goto(addr483);
            }
            this._dataIsDirty = false;
            if(_loc3_)
            {
               this.checkRewards();
               if(_loc3_ || _loc2_)
               {
                  this.stateIcon.visible = this._success;
                  if(_loc3_)
                  {
                     §§goto(addr61);
                  }
                  §§goto(addr402);
               }
               §§goto(addr393);
            }
            §§goto(addr124);
         }
      }
      
      private function checkRewards() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:ArrayCollection = null;
         var _loc2_:EventChallengeDetailViewVo = null;
         var _loc3_:int = 0;
         if(!(_loc7_ && Boolean(_loc1_)))
         {
            §§push(this._upsell);
            if(!_loc7_)
            {
               if(!§§pop())
               {
                  if(_loc7_ && Boolean(_loc2_))
                  {
                  }
                  addr112:
                  for each(_loc2_ in this._data.eventList[0].listOfChallenges)
                  {
                     if(!_loc7_)
                     {
                        _loc3_ = 0;
                        if(_loc6_)
                        {
                           if(_loc2_.state != QuestSystemStateConst.DONE)
                           {
                              continue;
                           }
                           if(!_loc7_)
                           {
                              _loc3_++;
                           }
                        }
                     }
                     _loc1_ = _loc2_.rewards;
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        this._drops = _loc2_.drops;
                        if(_loc6_)
                        {
                        }
                        addr171:
                        break;
                     }
                     this._currentChallengeId = _loc2_.id;
                     §§goto(addr171);
                  }
                  addr176:
               }
               else
               {
                  _loc1_ = this._data.eventList[0].rewardCollection;
               }
               this.rewardList.dataProvider = _loc1_;
               return;
            }
            addr42:
            if(!§§pop())
            {
               if(!(_loc7_ && Boolean(this)))
               {
                  §§push(this._data);
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     _loc1_ = §§pop().eventList[0].listOfChallenges[this._data.eventList[0].listOfChallenges.length - 1].rewards;
                     if(!(_loc7_ && Boolean(_loc1_)))
                     {
                        this._currentChallengeId = this._data.eventList[0].listOfChallenges[this._data.eventList[0].listOfChallenges.length - 1].id;
                     }
                  }
                  §§goto(addr176);
               }
               §§goto(addr112);
            }
            else
            {
               §§push(this._data);
            }
            if(§§pop() != null)
            {
            }
            §§goto(addr112);
         }
         §§goto(addr42);
         §§push(this._success);
      }
      
      public function get data() : CitySquareDetailViewVo
      {
         return this._data;
      }
      
      public function get currentChallengeId() : Number
      {
         return this._currentChallengeId;
      }
      
      public function get drops() : Vector.<DropInfoVo>
      {
         return this._drops;
      }
      
      private function _CitySquareRewardMiniLayer_Array1_c() : Array
      {
         return [this._CitySquareRewardMiniLayer_Group1_c(),this._CitySquareRewardMiniLayer_Group2_c(),this._CitySquareRewardMiniLayer_Group3_c(),this._CitySquareRewardMiniLayer_BriskImageDynaLib4_i()];
      }
      
      private function _CitySquareRewardMiniLayer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.top = 10;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.left = 10;
               if(_loc2_)
               {
               }
            }
            §§goto(addr62);
         }
         _loc1_.mxmlContent = [this._CitySquareRewardMiniLayer_BriskImageDynaLib1_c(),this._CitySquareRewardMiniLayer_BriskImageDynaLib2_i()];
         if(_loc2_)
         {
            §§goto(addr62);
         }
         addr62:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaBmpSourceName = "quest_polaroidframe";
            if(_loc2_ && _loc2_)
            {
            }
            addr59:
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr77);
            }
            §§goto(addr74);
         }
         _loc1_.dynaLibName = "gui_popups_questPopup";
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
            }
            addr74:
            _loc1_.document = this;
            addr77:
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _CitySquareRewardMiniLayer_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popup_events";
            if(_loc2_)
            {
               _loc1_.horizontalCenter = -1;
               if(_loc2_)
               {
                  _loc1_.verticalCenter = -1;
                  if(_loc2_)
                  {
                     _loc1_.id = "polaroidImage";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               addr83:
               BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
            }
            this.polaroidImage = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr83);
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.right = 30;
            if(_loc3_)
            {
               _loc1_.top = 20;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr61);
            }
         }
         _loc1_.mxmlContent = [this._CitySquareRewardMiniLayer_VGroup1_c()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr61);
               }
            }
         }
         addr61:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.gap = -5;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.mxmlContent = [this._CitySquareRewardMiniLayer_StickyNoteComponent1_c(),this._CitySquareRewardMiniLayer_VGroup2_c()];
               if(_loc3_)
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
      
      private function _CitySquareRewardMiniLayer_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(_loc3_)
         {
            _loc1_.styleName = "blue";
            if(!_loc2_)
            {
               _loc1_.height = 170;
               if(_loc2_)
               {
               }
               §§goto(addr62);
            }
            _loc1_.width = 245;
            if(_loc2_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._CitySquareRewardMiniLayer_Array5_c);
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr62);
         }
         addr62:
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr72:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_Array5_c() : Array
      {
         return [this._CitySquareRewardMiniLayer_List1_i(),this._CitySquareRewardMiniLayer_UiInfolayerAlignmentLine1_i()];
      }
      
      private function _CitySquareRewardMiniLayer_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!_loc3_)
         {
            _loc1_.itemRenderer = this._CitySquareRewardMiniLayer_ClassFactory1_c();
            if(_loc2_ || Boolean(this))
            {
               _loc1_.top = -16;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.setStyle("skinClass",QuestLayerRewardSkin);
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "rewardList";
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr106);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr90);
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr90:
            this.rewardList = _loc1_;
            if(!(_loc3_ && _loc2_))
            {
               addr100:
               BindingManager.executeBindings(this,"rewardList",this.rewardList);
            }
            addr106:
            return _loc1_;
         }
         §§goto(addr100);
      }
      
      private function _CitySquareRewardMiniLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc2_)
         {
            _loc1_.generator = RewardItemRenderer;
         }
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.left = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.top = 70;
               if(!_loc2_)
               {
                  _loc1_.right = 0;
                  if(_loc3_)
                  {
                     _loc1_.lineId = 0;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.id = "uiInfolayerAlignmentLine";
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 _loc1_.document = this;
                                 if(_loc2_)
                                 {
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               §§goto(addr105);
            }
            this.uiInfolayerAlignmentLine = _loc1_;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr105);
         }
         BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         addr105:
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.width = 245;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._CitySquareRewardMiniLayer_MultistateButton1_i()];
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr64);
               }
            }
         }
         _loc1_.document = this;
         addr64:
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.width = 204;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr78);
         }
         _loc1_.libNameLeft = "gui_popups_miniLayer";
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "okButton";
            if(_loc3_)
            {
            }
            addr61:
            _loc1_.document = this;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr78);
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr61);
            }
            §§goto(addr78);
         }
         addr78:
         this.okButton = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            addr88:
            BindingManager.executeBindings(this,"okButton",this.okButton);
         }
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.top = -18;
            if(_loc3_)
            {
            }
            §§goto(addr70);
         }
         _loc1_.mxmlContent = [this._CitySquareRewardMiniLayer_BriskImageDynaLib3_c(),this._CitySquareRewardMiniLayer_HGroup1_c()];
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
               }
            }
         }
         addr70:
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popup_citysquare_general";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "bubble_small";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.top = 0;
                  if(_loc2_)
                  {
                     _loc1_.left = 0;
                     if(!(_loc3_ && _loc3_))
                     {
                        _loc1_.mouseChildren = false;
                        if(!_loc3_)
                        {
                           _loc1_.mouseEnabled = false;
                           if(!_loc3_)
                           {
                              _loc1_.horizontalCenter = 0;
                              if(_loc2_ || Boolean(_loc1_))
                              {
                              }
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
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.width = 426;
            if(_loc3_)
            {
               _loc1_.height = 40;
               if(!_loc2_)
               {
                  _loc1_.top = 8;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr57:
                  _loc1_.horizontalAlign = "center";
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_)
                     {
                        _loc1_.mxmlContent = [this._CitySquareRewardMiniLayer_LocaLabel1_i()];
                        if(!_loc2_)
                        {
                           addr86:
                           if(!_loc1_.document)
                           {
                              if(_loc3_ || Boolean(_loc1_))
                              {
                              }
                           }
                        }
                        §§goto(addr99);
                     }
                  }
               }
               _loc1_.verticalAlign = "middle";
               if(!_loc2_)
               {
                  §§goto(addr57);
               }
               §§goto(addr86);
            }
         }
         _loc1_.document = this;
         addr99:
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.styleName = "miniLayerFlavourText";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr94);
            }
            §§goto(addr61);
         }
         _loc1_.maxDisplayedLines = 3;
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "flavourText";
            if(_loc2_ || _loc3_)
            {
               §§goto(addr61);
            }
            addr61:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr94);
            }
            this.flavourText = _loc1_;
            if(_loc2_)
            {
               BindingManager.executeBindings(this,"flavourText",this.flavourText);
            }
            §§goto(addr94);
         }
         addr94:
         return _loc1_;
      }
      
      private function _CitySquareRewardMiniLayer_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaBmpSourceName = "quest_bubble_icon_trophy";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(_loc3_ || _loc2_)
               {
                  _loc1_.left = 9;
                  if(_loc3_)
                  {
                     _loc1_.top = -70;
                     if(_loc2_ && _loc3_)
                     {
                     }
                     addr109:
                     BindingManager.executeBindings(this,"stateIcon",this.stateIcon);
                  }
                  §§goto(addr115);
               }
               §§goto(addr104);
            }
            §§goto(addr94);
         }
         _loc1_.visible = false;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.id = "stateIcon";
            if(_loc3_)
            {
            }
            §§goto(addr104);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr94:
               _loc1_.document = this;
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr104:
                  this.stateIcon = _loc1_;
                  if(!_loc2_)
                  {
                     §§goto(addr109);
                  }
                  §§goto(addr115);
               }
               addr115:
               return _loc1_;
            }
            §§goto(addr109);
         }
         §§goto(addr104);
      }
      
      private function _CitySquareRewardMiniLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || _loc1_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(!(_loc2_ && _loc3_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§pop()[0] = new Binding(this,function():uint
                     {
                        return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                     },null,"uiInfolayerAlignmentLine.alignment");
                  }
                  §§goto(addr71);
               }
            }
            §§push(§§newactivation());
         }
         addr71:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._800887486flavourText = param1;
                  if(_loc4_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get okButton() : MultistateButton
      {
         return this._1641788370okButton;
      }
      
      public function set okButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1641788370okButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"okButton",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1641788370okButton = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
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
               if(_loc4_ || Boolean(param1))
               {
                  this._2112922897polaroidImage = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"polaroidImage",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get rewardList() : List
      {
         return this._1690977389rewardList;
      }
      
      public function set rewardList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1690977389rewardList;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1690977389rewardList = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardList",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get stateIcon() : BriskImageDynaLib
      {
         return this._2086222678stateIcon;
      }
      
      public function set stateIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2086222678stateIcon;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(this))
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"stateIcon",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._2086222678stateIcon = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
               }
            }
         }
      }
   }
}

