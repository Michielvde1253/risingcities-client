package net.bigpoint.cityrama.view.quest.ui.components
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
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.detailViews.QuestGUIProxy;
   import net.bigpoint.cityrama.model.rewards.RewardLayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.player.QuestRewardInfoVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.components.RewardItemRenderer;
   import net.bigpoint.cityrama.view.common.components.StickyNoteComponent;
   import net.bigpoint.cityrama.view.miniLayer.components.skins.NextLevelUpRewardItemListSkin;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class WelcomeScreen extends PaperPopupWindow implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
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
      
      private var _97921but:MultistateButton;
      
      private var _1790120620characterName:LocaLabel;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _871500217introText:LocaLabel;
      
      private var _58259577layerTitle:LocaLabel;
      
      private var _2112922897polaroidImage:BriskImageDynaLib;
      
      private var _1440288096rewardItemList:List;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _creationIsDirty:Boolean = false;
      
      private var _data:Vector.<QuestRewardInfoVo>;
      
      private var _dataIsDirty:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function WelcomeScreen()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(_loc4_)
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc3_)
               {
                  addr106:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = [];
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc3_ && _loc1_)
                     {
                     }
                     addr137:
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_quest_ui_components_WelcomeScreenWatcherSetupUtil");
                     if(_loc4_ || _loc3_)
                     {
                     }
                     addr209:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_)
                     {
                        addr226:
                        this.showBackButton = false;
                        if(_loc4_)
                        {
                           addr231:
                           this.styleName = "introduction";
                           if(_loc3_ && _loc3_)
                           {
                           }
                           addr257:
                           i = 0;
                           addr256:
                        }
                        this.mxmlContentFactory = new DeferredInstanceFromFunction(this._WelcomeScreen_Array1_c);
                        if(!_loc3_)
                        {
                           addr249:
                           this.addEventListener("creationComplete",this.___WelcomeScreen_PaperPopupWindow1_creationComplete);
                           if(_loc4_)
                           {
                           }
                        }
                        §§goto(addr256);
                     }
                     loop0:
                     while(true)
                     {
                        §§push(§§newactivation());
                        loop1:
                        while(true)
                        {
                           §§push(§§pop().§§slot[4]);
                           while(true)
                           {
                              §§push(§§newactivation());
                              while(true)
                              {
                                 if(§§pop() < §§pop().§§slot[1].length)
                                 {
                                    Binding(bindings[i]).execute();
                                    if(!_loc4_)
                                    {
                                       continue loop0;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc3_ && Boolean(this))
                                    {
                                       continue loop1;
                                    }
                                    §§push(§§pop().§§slot[4]);
                                    if(!(_loc4_ || _loc2_))
                                    {
                                       break;
                                    }
                                    §§push(uint(§§pop() + 1));
                                    if(_loc3_)
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                       continue;
                                    }
                                    §§pop().§§slot[4] = §§pop();
                                    if(_loc4_)
                                    {
                                       continue loop0;
                                    }
                                 }
                                 return;
                              }
                           }
                        }
                     }
                  }
                  addr176:
                  _watcherSetupUtil.setup(this,function(param1:String):*
                  {
                     return target[param1];
                  },function(param1:String):*
                  {
                     return WelcomeScreen[param1];
                  },bindings,watchers);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                     if(!_loc3_)
                     {
                        §§goto(addr209);
                     }
                     §§goto(addr256);
                  }
                  §§goto(addr226);
               }
               §§push(§§newactivation());
               if(_loc4_ || _loc3_)
               {
                  §§pop().§§slot[5]["init"](null);
                  if(!_loc3_)
                  {
                     §§goto(addr176);
                  }
                  §§goto(addr256);
               }
               §§goto(addr257);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || Boolean(this))
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || _loc1_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc3_)
                        {
                           super();
                           if(!(_loc3_ && _loc1_))
                           {
                              mx_internal::_document = this;
                              if(_loc4_ || _loc1_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc3_ && _loc2_))
                                 {
                                    §§pop().§§slot[1] = this._WelcomeScreen_bindingsSetup();
                                    if(_loc3_)
                                    {
                                    }
                                 }
                                 §§goto(addr231);
                              }
                              §§goto(addr226);
                           }
                           §§goto(addr209);
                        }
                     }
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§goto(addr106);
                     }
                     §§goto(addr137);
                  }
                  §§goto(addr249);
               }
               §§goto(addr226);
            }
            addr124:
            if(_watcherSetupUtil == null)
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§goto(addr137);
                  }
               }
               §§goto(addr231);
            }
            §§goto(addr106);
         }
         §§pop().§§slot[3] = this;
         if(_loc4_)
         {
            §§goto(addr124);
         }
         §§goto(addr137);
      }
      
      private static function buildRewardData(param1:Vector.<QuestRewardInfoVo>) : ArrayCollection
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:RewardItemComponentVo = null;
         var _loc4_:QuestRewardInfoVo = null;
         var _loc2_:ArrayCollection = new ArrayCollection();
         for each(_loc4_ in param1)
         {
            _loc3_ = QuestGUIProxy.getRewardVoForQuestReward(_loc4_.questRewardVo,RewardItemComponentVo.SIZE_SMALL);
            if(!(_loc7_ && Boolean(_loc3_)))
            {
               if(_loc3_)
               {
                  if(!(_loc7_ && Boolean(_loc2_)))
                  {
                     _loc2_.addItem(_loc3_);
                  }
               }
            }
         }
         if(_loc8_ || WelcomeScreen)
         {
            RewardLayerProxy.sortRewardList(_loc2_);
         }
         return _loc2_;
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || WelcomeScreen)
         {
            WelcomeScreen._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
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
         }
         this.__moduleFactoryInitialized = true;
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
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._creationIsDirty = true;
            if(_loc2_)
            {
            }
            §§goto(addr22);
         }
         invalidateProperties();
         addr22:
      }
      
      public function set data(param1:Vector.<QuestRewardInfoVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_)
               {
                  this._dataIsDirty = true;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr44);
         }
         this._data = param1;
         addr44:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super.commitProperties();
            if(!(_loc2_ && _loc1_))
            {
               §§push(this._creationIsDirty);
               if(_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr51:
                     this.title = LocaUtils.getString("rcl.miniLayer.introduction","rcl.miniLayer.introduction.title");
                     if(_loc1_)
                     {
                     }
                     §§goto(addr145);
                  }
                  addr123:
                  §§push(this._dataIsDirty);
               }
               if(§§pop())
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     addr133:
                     this._dataIsDirty = false;
                     if(!_loc2_)
                     {
                        addr138:
                        this.rewardItemList.dataProvider = buildRewardData(this._data);
                     }
                  }
               }
               addr145:
               return;
            }
            this._creationIsDirty = false;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr51);
            }
            §§goto(addr133);
         }
         this.flavourText.text = LocaUtils.getString("rcl.miniLayer.introduction","rcl.miniLayer.introduction.flavourText");
         if(!_loc2_)
         {
            this.but.label = LocaUtils.getString("rcl.miniLayer.introduction","rcl.miniLayer.introduction.button");
            if(!_loc2_)
            {
               this.layerTitle.text = LocaUtils.getString("rcl.miniLayer.introduction","rcl.miniLayer.introduction.starterGifts");
               if(_loc1_)
               {
                  this.introText.text = LocaUtils.getString("rcl.miniLayer.introduction","rcl.miniLayer.introduction.sideAdvisorInfo");
                  if(_loc1_ || _loc2_)
                  {
                     this.characterName.text = LocaUtils.getString("rcl.miniLayer.introduction","rcl.miniLayer.introduction.characterName");
                     if(_loc2_)
                     {
                     }
                     §§goto(addr133);
                  }
                  §§goto(addr51);
               }
            }
            §§goto(addr123);
         }
         §§goto(addr138);
      }
      
      private function _WelcomeScreen_Array1_c() : Array
      {
         return [this._WelcomeScreen_Group1_c(),this._WelcomeScreen_Group4_c(),this._WelcomeScreen_Group5_c(),this._WelcomeScreen_Group7_c(),this._WelcomeScreen_MultistateButton1_i()];
      }
      
      private function _WelcomeScreen_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.right = 5;
            if(_loc3_ || _loc2_)
            {
               _loc1_.top = 70;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._WelcomeScreen_BriskImageDynaLib1_c(),this._WelcomeScreen_VGroup1_c()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr71);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _WelcomeScreen_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaBmpSourceName = "quadrillepaper_welcomescreen";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaLibName = "gui_popups_questPopup";
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _WelcomeScreen_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 476;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.top = 30;
               if(_loc3_)
               {
                  _loc1_.left = 30;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               _loc1_.gap = 1;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._WelcomeScreen_Group2_c(),this._WelcomeScreen_Group3_c()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr88);
            }
         }
         addr88:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _WelcomeScreen_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._WelcomeScreen_Rect1_c(),this._WelcomeScreen_LocaLabel1_i()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_Rect1_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_)
         {
            _loc1_.left = 5;
            if(_loc2_ || _loc3_)
            {
               _loc1_.right = 5;
               if(_loc2_)
               {
                  _loc1_.bottomLeftRadiusX = 10;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr59:
                  _loc1_.bottomRightRadiusY = 30;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.topLeftRadiusX = 10;
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        _loc1_.topLeftRadiusY = 30;
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           addr96:
                           _loc1_.topRightRadiusX = 10;
                           if(_loc3_)
                           {
                           }
                           §§goto(addr155);
                        }
                     }
                     §§goto(addr151);
                  }
                  _loc1_.topRightRadiusY = 30;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr144);
               }
               _loc1_.height = 25;
               if(_loc3_ && _loc2_)
               {
               }
               §§goto(addr151);
            }
            _loc1_.maxHeight = 25;
            if(!_loc3_)
            {
               _loc1_.fill = this._WelcomeScreen_RadialGradient1_c();
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr151);
            }
            addr144:
            _loc1_.filters = [this._WelcomeScreen_DropShadowFilter1_c()];
            if(!_loc3_)
            {
               addr151:
               _loc1_.initialized(this,null);
               §§goto(addr155);
            }
            addr155:
            return _loc1_;
         }
         _loc1_.bottomLeftRadiusY = 30;
         if(!_loc3_)
         {
            _loc1_.bottomRightRadiusX = 10;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr59);
            }
         }
         §§goto(addr96);
      }
      
      private function _WelcomeScreen_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadialGradient = new RadialGradient();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.entries = [this._WelcomeScreen_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.color = 165328;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.ratio = 0.5;
               if(_loc2_)
               {
               }
               §§goto(addr49);
            }
         }
         _loc1_.alpha = 0.45;
         addr49:
         return _loc1_;
      }
      
      private function _WelcomeScreen_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(_loc2_)
         {
            _loc1_.distance = 0;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr73);
         }
         _loc1_.blurX = 3;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.blurY = 3;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.color = 165328;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr73);
               }
            }
         }
         addr73:
         _loc1_.alpha = 0.45;
         return _loc1_;
      }
      
      private function _WelcomeScreen_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr71);
         }
         _loc1_.top = 8;
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.styleName = "infoLayerTitle";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "layerTitle";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr76);
               }
            }
         }
         addr71:
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr76:
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr103);
            }
         }
         this.layerTitle = _loc1_;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr103);
         }
         addr103:
         BindingManager.executeBindings(this,"layerTitle",this.layerTitle);
         return _loc1_;
      }
      
      private function _WelcomeScreen_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.left = 10;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr47);
         }
         _loc1_.width = 450;
         if(!_loc2_)
         {
            addr47:
            _loc1_.height = 145;
            if(_loc3_ || _loc2_)
            {
               _loc1_.mxmlContent = [this._WelcomeScreen_List1_i(),this._WelcomeScreen_UiInfolayerAlignmentLine1_i()];
               addr57:
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            return _loc1_;
         }
         §§goto(addr57);
      }
      
      private function _WelcomeScreen_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_)
         {
            _loc1_.itemRenderer = this._WelcomeScreen_ClassFactory1_c();
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                     _loc1_.setStyle("skinClass",NextLevelUpRewardItemListSkin);
                     if(!_loc3_)
                     {
                        _loc1_.id = "rewardItemList";
                        if(_loc2_)
                        {
                        }
                        §§goto(addr90);
                     }
                  }
               }
               §§goto(addr80);
            }
            §§goto(addr63);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr63:
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
                  addr80:
                  this.rewardItemList = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr90);
            }
            addr90:
            BindingManager.executeBindings(this,"rewardItemList",this.rewardItemList);
            return _loc1_;
         }
         §§goto(addr80);
      }
      
      private function _WelcomeScreen_ClassFactory1_c() : ClassFactory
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
      
      private function _WelcomeScreen_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!_loc2_)
         {
            _loc1_.left = 0;
            if(_loc3_ || _loc3_)
            {
               _loc1_.top = 70;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.right = 0;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.lineId = 0;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  _loc1_.id = "uiInfolayerAlignmentLine";
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.uiInfolayerAlignmentLine = _loc1_;
               if(_loc3_)
               {
               }
            }
            BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 100;
            if(_loc2_)
            {
               _loc1_.left = 20;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.mxmlContent = [this._WelcomeScreen_StickyNoteComponent1_c(),this._WelcomeScreen_BriskImageDynaLib2_c(),this._WelcomeScreen_BriskImageDynaLib3_i(),this._WelcomeScreen_BriskImageDynaLib4_c(),this._WelcomeScreen_BriskImageDynaLib5_c()];
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               §§goto(addr76);
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _WelcomeScreen_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.width = 180;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.top = 210;
                  if(_loc3_)
                  {
                  }
               }
               addr68:
               _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._WelcomeScreen_Array9_c);
               if(_loc2_ || _loc3_)
               {
                  addr81:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
            _loc1_.height = 65;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr68);
            }
            §§goto(addr81);
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_Array9_c() : Array
      {
         return [this._WelcomeScreen_LocaLabel2_i()];
      }
      
      private function _WelcomeScreen_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.verticalCenter = -2;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc3_)
                  {
                     _loc1_.styleName = "featureBubbleText";
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.id = "characterName";
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        §§goto(addr104);
                     }
                  }
               }
               addr94:
               this.characterName = _loc1_;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr104);
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr104:
               BindingManager.executeBindings(this,"characterName",this.characterName);
               return _loc1_;
            }
         }
         §§goto(addr94);
      }
      
      private function _WelcomeScreen_BriskImageDynaLib2_c() : BriskImageDynaLib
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
            addr78:
            _loc1_.document = this;
            §§goto(addr81);
         }
         _loc1_.dynaBmpSourceName = "quest_polaroidframe";
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.top = 0;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr81);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
               }
            }
            addr81:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _WelcomeScreen_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "welcomeScreen_character";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr104);
         }
         _loc1_.top = 10;
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = -1;
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "polaroidImage";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr88:
                  this.polaroidImage = _loc1_;
                  if(!(_loc3_ && _loc2_))
                  {
                     BindingManager.executeBindings(this,"polaroidImage",this.polaroidImage);
                  }
               }
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr88);
            }
         }
         addr104:
         return _loc1_;
      }
      
      private function _WelcomeScreen_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.top = -5;
                  if(_loc2_)
                  {
                  }
                  addr84:
                  _loc1_.document = this;
               }
               addr69:
               _loc1_.horizontalCenter = -1;
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr79:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr84);
            }
            _loc1_.width = 130;
            if(!_loc2_)
            {
               §§goto(addr69);
            }
            §§goto(addr79);
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.dynaBmpSourceName = "postit_tape_top";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = 210;
                  if(_loc2_)
                  {
                     _loc1_.width = 130;
                     if(!_loc3_)
                     {
                        _loc1_.horizontalCenter = -1;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
                  §§goto(addr81);
               }
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr78:
               _loc1_.document = this;
               §§goto(addr81);
            }
         }
         addr81:
         return _loc1_;
      }
      
      private function _WelcomeScreen_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.top = 250;
            if(_loc2_)
            {
               _loc1_.left = 205;
               if(!_loc3_)
               {
                  _loc1_.height = 140;
                  if(_loc2_)
                  {
                  }
                  addr66:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        addr76:
                        _loc1_.document = this;
                     }
                  }
               }
            }
            _loc1_.mxmlContent = [this._WelcomeScreen_BriskImageDynaLib6_c(),this._WelcomeScreen_BriskImageDynaLib7_c(),this._WelcomeScreen_Group6_c(),this._WelcomeScreen_LocaLabel3_i()];
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr66);
            }
            §§goto(addr76);
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "bubble_small";
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.bottom = 0;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr78);
               }
            }
            _loc1_.left = 0;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr78);
            }
         }
         addr78:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _WelcomeScreen_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr52);
         }
         _loc1_.dynaBmpSourceName = "quest_bubble_icon_info";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr52);
         }
         addr52:
         _loc1_.top = 0;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.left = 20;
            if(_loc3_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 40;
            if(_loc3_)
            {
               _loc1_.right = 10;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._WelcomeScreen_BriskImageDynaLib8_c(),this._WelcomeScreen_BriskImageDynaLib9_c()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr66);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _WelcomeScreen_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "questmarker_base";
               if(_loc2_)
               {
               }
            }
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
            }
            addr68:
            _loc1_.document = this;
            §§goto(addr71);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            addr71:
            return _loc1_;
         }
         §§goto(addr68);
      }
      
      private function _WelcomeScreen_BriskImageDynaLib9_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_ui_questSide";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "quest51005";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = 0;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _WelcomeScreen_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.top = 40;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.left = 60;
               if(_loc3_)
               {
               }
               §§goto(addr93);
            }
            _loc1_.styleName = "welcomeIntroText";
            if(!_loc3_)
            {
               _loc1_.width = 180;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.id = "introText";
                  if(_loc2_)
                  {
                  }
               }
               addr83:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr93);
               }
               §§goto(addr98);
            }
            §§goto(addr93);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr83);
            }
         }
         addr93:
         this.introText = _loc1_;
         if(!_loc3_)
         {
            addr98:
            BindingManager.executeBindings(this,"introText",this.introText);
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.top = 18;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._WelcomeScreen_BriskImageDynaLib10_c(),this._WelcomeScreen_HGroup1_c()];
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr66);
            }
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _WelcomeScreen_BriskImageDynaLib10_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_questPopup";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "bubble-top";
               if(_loc2_ && _loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 700;
            if(!_loc2_)
            {
               _loc1_.height = 58;
               if(_loc3_)
               {
                  _loc1_.top = 10;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.horizontalCenter = 0;
                     if(!_loc2_)
                     {
                        _loc1_.verticalAlign = "middle";
                        if(!(_loc2_ && _loc3_))
                        {
                           _loc1_.horizontalAlign = "center";
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr99);
               }
               _loc1_.mxmlContent = [this._WelcomeScreen_LocaLabel4_i()];
               if(_loc3_ || _loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr99);
         }
         _loc1_.document = this;
         addr99:
         return _loc1_;
      }
      
      private function _WelcomeScreen_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 90;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.maxDisplayedLines = 4;
               if(_loc3_)
               {
                  _loc1_.styleName = "miniLayerFlavourText";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr89);
            }
            _loc1_.id = "flavourText";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"flavourText",this.flavourText);
         addr89:
         this.flavourText = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _WelcomeScreen_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.bottom = 15;
            if(!_loc2_)
            {
               _loc1_.right = 5;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr84:
               BindingManager.executeBindings(this,"but",this.but);
            }
            §§goto(addr90);
         }
         _loc1_.width = 184;
         if(_loc3_)
         {
            _loc1_.label = "Button";
            if(_loc3_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.id = "but";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            this.but = _loc1_;
            if(!_loc2_)
            {
               §§goto(addr84);
            }
         }
         addr90:
         return _loc1_;
      }
      
      public function ___WelcomeScreen_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _WelcomeScreen_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(!_loc2_)
            {
               §§push(§§newactivation());
               if(!(_loc2_ && _loc1_))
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
      public function get but() : MultistateButton
      {
         return this._97921but;
      }
      
      public function set but(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._97921but;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"but",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._97921but = param1;
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr53);
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get characterName() : LocaLabel
      {
         return this._1790120620characterName;
      }
      
      public function set characterName(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1790120620characterName;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1790120620characterName = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"characterName",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr54:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._800887486flavourText = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get introText() : LocaLabel
      {
         return this._871500217introText;
      }
      
      public function set introText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._871500217introText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._871500217introText = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"introText",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get layerTitle() : LocaLabel
      {
         return this._58259577layerTitle;
      }
      
      public function set layerTitle(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._58259577layerTitle;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._58259577layerTitle = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"layerTitle",_loc2_,param1));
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._2112922897polaroidImage = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
      public function get rewardItemList() : List
      {
         return this._1440288096rewardItemList;
      }
      
      public function set rewardItemList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1440288096rewardItemList;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1440288096rewardItemList = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rewardItemList",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1218573432uiInfolayerAlignmentLine = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            addr72:
            return;
         }
         §§goto(addr64);
      }
   }
}

