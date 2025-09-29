package net.bigpoint.cityrama.view.application.ui.components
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
   import flex.util.ui.throbber.SimpleThrobber;
   import mx.binding.*;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.UIComponent;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.events.ResizeEvent;
   import mx.filters.*;
   import mx.graphics.SolidColor;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.application.ui.skins.RoundedBorderContainerSkin;
   import net.bigpoint.cityrama.view.assistants.ui.components.PatrolSideMenu;
   import net.bigpoint.cityrama.view.assistants.ui.components.RentCollectorSideMenu;
   import net.bigpoint.cityrama.view.bonusDay.components.BonusDaySideMenu;
   import net.bigpoint.cityrama.view.citysquare.ui.components.CitySquareSideMenu;
   import net.bigpoint.cityrama.view.emergencyTV.components.EmergencyTV;
   import net.bigpoint.cityrama.view.featuredEvent.components.FeaturedEventSideMenu;
   import net.bigpoint.cityrama.view.hud.ui.components.HUDBar;
   import net.bigpoint.cityrama.view.mainMenu.ui.components.MainMenuComponent;
   import net.bigpoint.cityrama.view.quest.ui.components.QuestSideMenu;
   import net.bigpoint.cityrama.view.settingsbar.ui.components.SettingsBarView;
   import net.bigpoint.cityrama.view.settingsbar.ui.dev.QMConsole;
   import spark.components.Group;
   import spark.components.SkinnableContainer;
   import spark.components.VGroup;
   import spark.core.SpriteVisualElement;
   import spark.layouts.BasicLayout;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class MainView extends SkinnableContainer implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && MainView))
      {
         _skinParts = {"contentGroup":false};
      }
      
      private var _1435677619animationlayer:SpriteVisualElement;
      
      private var _1295031491backgroundLayer:SpriteVisualElement;
      
      private var _363462003bonusDaySideMenu:BonusDaySideMenu;
      
      private var _1829289506citySquareSideMenu:CitySquareSideMenu;
      
      private var _1252512586confirmationGroup:Group;
      
      private var _95458899debug:SpriteVisualElement;
      
      private var _1060074073dropIconsAnimation:SpriteVisualElement;
      
      private var _2113777619emergencyTV:EmergencyTV;
      
      private var _822511234featuredEventSideMenu:FeaturedEventSideMenu;
      
      private var _588300439fieldlayer:SpriteVisualElement;
      
      private var _1206437988hudBar:HUDBar;
      
      private var _15981585infoandIconLayer:Group;
      
      private var _1590589631inventoryTopBarView:Group;
      
      private var _1127858469mainMenuComponent:MainMenuComponent;
      
      private var _1470952182modalCover:Group;
      
      private var _414951403modalCoverTop:Group;
      
      private var _1625777113mouseAttachLayer:MouseAttachLayerView;
      
      private var _2071765566patrolSideMenu:PatrolSideMenu;
      
      private var _450167499popupContainer:Group;
      
      private var _2051980320popupContainerTop:Group;
      
      private var _779330213popupStackContainer:Group;
      
      private var _1566742416popupStackContainerTop:Group;
      
      private var _1605401341preloader_ui:UIComponent;
      
      private var _1225037723qmConsole:QMConsole;
      
      private var _985870572questSideInfoView:QuestSideMenu;
      
      private var _457243152rentCollectorSideView:RentCollectorSideMenu;
      
      private var _3959901settingBar:SettingsBarView;
      
      private var _155134962statsLayer:SpriteVisualElement;
      
      private var _491527052uiInfolayerView:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private const simpleThrobber:SimpleThrobber;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function MainView()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§push(null);
            if(!(_loc4_ && Boolean(this)))
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                  }
                  addr105:
                  §§pop().§§slot[1] = this._MainView_bindingsSetup();
                  if(!(_loc4_ && Boolean(this)))
                  {
                     addr116:
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§pop().§§slot[2] = [];
                        if(_loc4_)
                        {
                        }
                        addr159:
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           addr162:
                           §§pop().§§slot[5]["init"](null);
                           if(!(_loc4_ && _loc2_))
                           {
                              addr179:
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return MainView[param1];
                              },bindings,watchers);
                              if(_loc3_)
                              {
                                 addr190:
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              addr238:
                              this.addEventListener("creationComplete",this.___MainView_SkinnableContainer1_creationComplete);
                              if(_loc3_)
                              {
                                 addr245:
                                 this.addEventListener("resize",this.___MainView_SkinnableContainer1_resize);
                                 if(!_loc4_)
                                 {
                                    addr252:
                                    §§push(§§newactivation());
                                 }
                              }
                           }
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(!_loc4_)
                           {
                              addr224:
                              this.layout = this._MainView_BasicLayout1_c();
                              if(!_loc4_)
                              {
                                 this.mxmlContentFactory = new DeferredInstanceFromFunction(this._MainView_Array1_c);
                                 if(!_loc4_)
                                 {
                                    §§goto(addr238);
                                 }
                              }
                              §§goto(addr245);
                           }
                           §§goto(addr252);
                        }
                     }
                     addr253:
                     §§pop().§§slot[4] = 0;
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
                              if(!_loc3_)
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§push(§§pop().§§slot[4]);
                                 if(!_loc4_)
                                 {
                                    §§push(uint(§§pop() + 1));
                                    if(_loc3_ || _loc2_)
                                    {
                                       §§push(§§newactivation());
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          §§pop().§§slot[4] = §§pop();
                                          if(_loc4_)
                                          {
                                             break;
                                          }
                                          continue loop0;
                                       }
                                       continue;
                                    }
                                 }
                                 continue loop2;
                              }
                              continue loop1;
                           }
                           return;
                        }
                     }
                  }
               }
               §§push(§§newactivation());
               if(!_loc4_)
               {
                  §§pop().§§slot[3] = this;
                  if(!_loc4_)
                  {
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc4_)
                        {
                        }
                        §§goto(addr190);
                     }
                     §§goto(addr179);
                  }
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_application_ui_components_MainViewWatcherSetupUtil");
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr159);
                     }
                     §§goto(addr252);
                  }
                  §§goto(addr162);
               }
               §§goto(addr253);
            }
            addr41:
            §§pop().§§slot[5] = §§pop();
            if(!_loc4_)
            {
               this.simpleThrobber = new SimpleThrobber(50,50,5);
               if(_loc3_ || _loc1_)
               {
                  this.mx_internal::_bindings = [];
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr79:
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!(_loc4_ && _loc3_))
                  {
                     super();
                     if(_loc4_)
                     {
                     }
                     §§goto(addr162);
                  }
                  mx_internal::_document = this;
                  if(_loc3_)
                  {
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§goto(addr105);
                     }
                     §§goto(addr253);
                  }
                  §§goto(addr116);
               }
               §§goto(addr224);
            }
            this.mx_internal::_watchers = [];
            if(_loc3_)
            {
               this.mx_internal::_bindingsByDestination = {};
               if(!_loc4_)
               {
                  §§goto(addr79);
               }
               §§goto(addr179);
            }
            §§goto(addr159);
         }
         §§goto(addr41);
         §§push(null);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            MainView._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var factory:IFlexModuleFactory;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         factory = param1;
         if(!(_loc4_ && _loc3_))
         {
            super.moduleFactory = factory;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     return;
                  }
                  addr75:
                  if(!this.styleDeclaration)
                  {
                     if(_loc3_)
                     {
                        this.styleDeclaration = new CSSStyleDeclaration(null,styleManager);
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
                  if(!(_loc4_ && _loc2_))
                  {
                     §§goto(addr75);
                  }
               }
            }
            this.styleDeclaration.defaultFactory = function():void
            {
               this.skinClass = RoundedBorderContainerSkin;
            };
         }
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
      
      public function detachThrobber() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            if(this.preloader_ui.numChildren >= 1)
            {
               if(_loc1_)
               {
               }
            }
            §§goto(addr40);
         }
         this.preloader_ui.removeChild(this.simpleThrobber);
         addr40:
      }
      
      public function attachThrobber() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            this.preloader_ui.addChild(this.simpleThrobber);
            if(!(_loc2_ && _loc2_))
            {
               this.simpleThrobber.start();
            }
         }
      }
      
      private function syncStage(param1:Event) : void
      {
      }
      
      private function creationCompleteHandler() : void
      {
      }
      
      private function init() : void
      {
      }
      
      private function _MainView_BasicLayout1_c() : BasicLayout
      {
         return new BasicLayout();
      }
      
      private function _MainView_Array1_c() : Array
      {
         return [this._MainView_Rect1_c(),this._MainView_Group1_c(),this._MainView_EmergencyTV1_i(),this._MainView_SpriteVisualElement5_i(),this._MainView_UIComponent1_i(),this._MainView_SpriteVisualElement6_i(),this._MainView_Group13_i(),this._MainView_Group14_i(),this._MainView_MouseAttachLayerView1_i(),this._MainView_QMConsole1_i()];
      }
      
      private function _MainView_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!_loc2_)
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
               _loc1_.left = 0;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr52);
            }
         }
         _loc1_.bottom = 0;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr52:
            _loc1_.right = 0;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.fill = this._MainView_SolidColor1_c();
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr80:
                  _loc1_.initialized(this,null);
               }
            }
            return _loc1_;
         }
         §§goto(addr80);
      }
      
      private function _MainView_SolidColor1_c() : SolidColor
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SolidColor = new SolidColor();
         if(!_loc3_)
         {
            _loc1_.color = 7706950;
         }
         return _loc1_;
      }
      
      private function _MainView_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.top = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.left = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.bottom = 0;
                  if(_loc2_)
                  {
                     _loc1_.right = 0;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr120);
               }
            }
            _loc1_.mxmlContent = [this._MainView_Group2_c(),this._MainView_SpriteVisualElement2_i(),this._MainView_Group3_i(),this._MainView_Group4_i(),this._MainView_VGroup1_c(),this._MainView_Group5_c(),this._MainView_SpriteVisualElement3_i(),this._MainView_SettingsBarView1_i(),this._MainView_SpriteVisualElement4_i(),this._MainView_HUDBar1_i(),this._MainView_QuestSideMenu1_i(),this._MainView_Group12_c()];
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr120);
         }
         _loc1_.document = this;
         addr120:
         return _loc1_;
      }
      
      private function _MainView_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.top = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr89);
         }
         _loc1_.left = 0;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.bottom = 0;
            if(!_loc2_)
            {
               _loc1_.right = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr89);
            }
         }
         _loc1_.mxmlContent = [this._MainView_SpriteVisualElement1_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr89);
         }
         _loc1_.document = this;
         addr89:
         return _loc1_;
      }
      
      private function _MainView_SpriteVisualElement1_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.top = 0;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.left = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.bottom = 0;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            _loc1_.right = 0;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.initialized(this,"backgroundLayer");
         if(!_loc3_)
         {
            addr74:
            this.backgroundLayer = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         addr79:
         BindingManager.executeBindings(this,"backgroundLayer",this.backgroundLayer);
         return _loc1_;
      }
      
      private function _MainView_SpriteVisualElement2_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(_loc2_ || _loc2_)
         {
            _loc1_.top = 0;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.left = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.bottom = 0;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.right = 0;
                     if(_loc2_)
                     {
                     }
                     addr79:
                     this.fieldlayer = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr90);
            }
            §§goto(addr84);
         }
         _loc1_.initialized(this,"fieldlayer");
         if(_loc2_)
         {
            §§goto(addr79);
         }
         addr84:
         BindingManager.executeBindings(this,"fieldlayer",this.fieldlayer);
         addr90:
         return _loc1_;
      }
      
      private function _MainView_Group3_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 0;
            if(!_loc2_)
            {
               _loc1_.left = 0;
               if(_loc3_)
               {
                  _loc1_.mouseChildren = false;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            §§goto(addr94);
         }
         _loc1_.mouseEnabled = false;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mouseEnabledWhereTransparent = false;
            if(_loc3_)
            {
            }
            addr94:
            BindingManager.executeBindings(this,"infoandIconLayer",this.infoandIconLayer);
            §§goto(addr100);
         }
         _loc1_.id = "infoandIconLayer";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            this.infoandIconLayer = _loc1_;
            if(_loc3_)
            {
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr94);
      }
      
      private function _MainView_Group4_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 5;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.left = 72;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               _loc1_.right = 72;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.id = "inventoryTopBarView";
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               this.inventoryTopBarView = _loc1_;
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr119);
         }
         BindingManager.executeBindings(this,"inventoryTopBarView",this.inventoryTopBarView);
         addr119:
         return _loc1_;
      }
      
      private function _MainView_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.top = 65;
            if(!_loc3_)
            {
               _loc1_.right = 9;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.gap = 9;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr81);
               }
            }
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._MainView_FeaturedEventSideMenu1_i(),this._MainView_BonusDaySideMenu1_i(),this._MainView_CitySquareSideMenu1_i(),this._MainView_RentCollectorSideMenu1_i(),this._MainView_PatrolSideMenu1_i()];
         if(_loc2_)
         {
            addr68:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  addr78:
                  _loc1_.document = this;
               }
            }
            addr81:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      private function _MainView_FeaturedEventSideMenu1_i() : FeaturedEventSideMenu
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:FeaturedEventSideMenu = new FeaturedEventSideMenu();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.includeInLayout = false;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.visible = false;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "featuredEventSideMenu";
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr79:
                  this.featuredEventSideMenu = _loc1_;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr95);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               §§goto(addr79);
            }
         }
         BindingManager.executeBindings(this,"featuredEventSideMenu",this.featuredEventSideMenu);
         addr95:
         return _loc1_;
      }
      
      private function _MainView_BonusDaySideMenu1_i() : BonusDaySideMenu
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BonusDaySideMenu = new BonusDaySideMenu();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.includeInLayout = true;
            if(_loc3_)
            {
               _loc1_.visible = true;
               if(_loc3_)
               {
                  _loc1_.id = "bonusDaySideMenu";
                  if(_loc2_)
                  {
                  }
                  addr64:
                  this.bonusDaySideMenu = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr80);
               }
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            addr74:
            BindingManager.executeBindings(this,"bonusDaySideMenu",this.bonusDaySideMenu);
            addr80:
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _MainView_CitySquareSideMenu1_i() : CitySquareSideMenu
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CitySquareSideMenu = new CitySquareSideMenu();
         if(_loc3_)
         {
            _loc1_.includeInLayout = false;
            if(!_loc2_)
            {
               _loc1_.visible = false;
               if(_loc2_ && Boolean(this))
               {
               }
               addr59:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr64:
                  this.citySquareSideMenu = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr80);
               }
            }
            _loc1_.id = "citySquareSideMenu";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  addr80:
                  return _loc1_;
               }
               §§goto(addr64);
            }
            §§goto(addr59);
         }
         BindingManager.executeBindings(this,"citySquareSideMenu",this.citySquareSideMenu);
         §§goto(addr64);
      }
      
      private function _MainView_RentCollectorSideMenu1_i() : RentCollectorSideMenu
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RentCollectorSideMenu = new RentCollectorSideMenu();
         if(_loc2_)
         {
            _loc1_.id = "rentCollectorSideView";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               this.rentCollectorSideView = _loc1_;
               if(_loc2_)
               {
               }
            }
            BindingManager.executeBindings(this,"rentCollectorSideView",this.rentCollectorSideView);
         }
         return _loc1_;
      }
      
      private function _MainView_PatrolSideMenu1_i() : PatrolSideMenu
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PatrolSideMenu = new PatrolSideMenu();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
               _loc1_.visible = false;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               §§goto(addr94);
            }
            _loc1_.id = "patrolSideMenu";
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            addr88:
            BindingManager.executeBindings(this,"patrolSideMenu",this.patrolSideMenu);
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr94);
            }
            §§goto(addr88);
         }
         this.patrolSideMenu = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr88);
         }
         addr94:
         return _loc1_;
      }
      
      private function _MainView_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(_loc2_)
               {
                  _loc1_.bottom = 0;
                  if(_loc2_)
                  {
                     _loc1_.right = 0;
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr85);
               }
               _loc1_.mxmlContent = [this._MainView_Group6_i(),this._MainView_Group7_i(),this._MainView_Group8_i(),this._MainView_Group9_i(),this._MainView_Group10_i(),this._MainView_Group11_i()];
               if(_loc2_ || _loc3_)
               {
               }
               §§goto(addr85);
            }
         }
         _loc1_.document = this;
         addr85:
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _MainView_Group6_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.bottom = 0;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.right = 0;
                     if(_loc2_)
                     {
                        _loc1_.visible = false;
                        if(_loc2_ || Boolean(this))
                        {
                           _loc1_.mxmlContent = [this._MainView_Rect2_c()];
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                        §§goto(addr115);
                     }
                  }
               }
               addr88:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               §§goto(addr115);
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr115);
         }
         _loc1_.id = "modalCover";
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr88);
         }
         addr115:
         this.modalCover = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            BindingManager.executeBindings(this,"modalCover",this.modalCover);
         }
         return _loc1_;
      }
      
      private function _MainView_Rect2_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.left = 0;
               if(_loc2_)
               {
                  _loc1_.bottom = 0;
                  if(_loc2_)
                  {
                     _loc1_.right = 0;
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr69:
               _loc1_.initialized(this,null);
            }
            §§goto(addr73);
         }
         _loc1_.fill = this._MainView_SolidColor2_c();
         if(_loc2_ || _loc2_)
         {
            §§goto(addr69);
         }
         addr73:
         return _loc1_;
      }
      
      private function _MainView_SolidColor2_c() : SolidColor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColor = new SolidColor();
         if(_loc3_ || _loc2_)
         {
            _loc1_.color = 0;
            if(_loc2_)
            {
            }
            §§goto(addr40);
         }
         _loc1_.alpha = 0.6;
         addr40:
         return _loc1_;
      }
      
      private function _MainView_Group7_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr34);
         }
         _loc1_.left = 0;
         if(_loc2_)
         {
            addr34:
            _loc1_.bottom = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.right = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.visible = false;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr81:
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        addr91:
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     addr118:
                     BindingManager.executeBindings(this,"popupContainer",this.popupContainer);
                  }
                  this.popupContainer = _loc1_;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr118);
                  }
               }
               _loc1_.id = "popupContainer";
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr81);
               }
               §§goto(addr91);
            }
            return _loc1_;
         }
         §§goto(addr91);
      }
      
      private function _MainView_Group8_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.bottom = 0;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr109);
               }
               _loc1_.right = 0;
               if(_loc2_)
               {
                  _loc1_.visible = false;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr71:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  addr93:
                  this.popupStackContainer = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr109);
               }
               BindingManager.executeBindings(this,"popupStackContainer",this.popupStackContainer);
               §§goto(addr109);
            }
            §§goto(addr88);
         }
         _loc1_.id = "popupStackContainer";
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr71);
         }
         addr88:
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr93);
         }
         addr109:
         return _loc1_;
      }
      
      private function _MainView_Group9_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 0;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.left = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.bottom = 0;
                  if(!_loc2_)
                  {
                     _loc1_.right = 0;
                     if(_loc3_)
                     {
                        _loc1_.visible = false;
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.mxmlContent = [this._MainView_Rect3_c()];
                           if(_loc2_ && _loc3_)
                           {
                           }
                        }
                     }
                  }
                  addr84:
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.document = this;
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               addr111:
               this.modalCoverTop = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"modalCoverTop",this.modalCoverTop);
               }
            }
            return _loc1_;
         }
         _loc1_.id = "modalCoverTop";
         if(!_loc2_)
         {
            §§goto(addr84);
         }
         §§goto(addr111);
      }
      
      private function _MainView_Rect3_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.left = 0;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.bottom = 0;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         addr51:
         _loc1_.right = 0;
         if(_loc2_ || _loc3_)
         {
            _loc1_.fill = this._MainView_SolidColor3_c();
            if(!(_loc3_ && _loc2_))
            {
               addr79:
               _loc1_.initialized(this,null);
            }
         }
         return _loc1_;
      }
      
      private function _MainView_SolidColor3_c() : SolidColor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColor = new SolidColor();
         if(_loc3_)
         {
            _loc1_.color = 0;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr40);
         }
         _loc1_.alpha = 0.6;
         addr40:
         return _loc1_;
      }
      
      private function _MainView_Group10_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.top = 0;
            if(!_loc2_)
            {
               _loc1_.left = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.bottom = 0;
                  if(_loc3_)
                  {
                     _loc1_.right = 0;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr99:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr115);
               }
               _loc1_.visible = false;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "popupContainerTop";
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr115:
                  return _loc1_;
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     §§goto(addr99);
                  }
               }
            }
            addr109:
            BindingManager.executeBindings(this,"popupContainerTop",this.popupContainerTop);
            §§goto(addr99);
         }
         this.popupContainerTop = _loc1_;
         if(_loc3_)
         {
            §§goto(addr109);
         }
         §§goto(addr99);
      }
      
      private function _MainView_Group11_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(!_loc3_)
               {
                  _loc1_.bottom = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  addr61:
                  _loc1_.id = "popupStackContainerTop";
                  if(_loc2_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                           addr76:
                           _loc1_.document = this;
                           if(_loc3_ && _loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr109);
               }
               this.popupStackContainerTop = _loc1_;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr109);
            }
            BindingManager.executeBindings(this,"popupStackContainerTop",this.popupStackContainerTop);
            addr109:
            return _loc1_;
         }
         _loc1_.right = 0;
         if(!_loc3_)
         {
            _loc1_.visible = false;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr76);
         }
         §§goto(addr61);
      }
      
      private function _MainView_SpriteVisualElement3_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!_loc3_)
         {
            _loc1_.mouseEnabled = false;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mouseChildren = false;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr79);
            }
         }
         _loc1_.percentWidth = 100;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
            }
            §§goto(addr89);
         }
         _loc1_.initialized(this,"dropIconsAnimation");
         if(_loc2_ || _loc3_)
         {
            §§goto(addr79);
         }
         addr79:
         this.dropIconsAnimation = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr89:
            BindingManager.executeBindings(this,"dropIconsAnimation",this.dropIconsAnimation);
         }
         return _loc1_;
      }
      
      private function _MainView_SettingsBarView1_i() : SettingsBarView
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SettingsBarView = new SettingsBarView();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.bottom = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.right = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.visible = false;
                  if(_loc2_)
                  {
                  }
                  addr84:
                  this.settingBar = _loc1_;
                  if(!(_loc2_ && _loc2_))
                  {
                     addr94:
                     BindingManager.executeBindings(this,"settingBar",this.settingBar);
                  }
               }
               _loc1_.id = "settingBar";
               if(_loc3_ || _loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr94);
            }
            return _loc1_;
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr84);
         }
         §§goto(addr94);
      }
      
      private function _MainView_SpriteVisualElement4_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(_loc3_)
         {
            _loc1_.mouseEnabled = false;
            if(_loc3_)
            {
               _loc1_.mouseChildren = false;
               if(!_loc2_)
               {
                  _loc1_.width = 70;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.bottom = 0;
                     if(_loc3_)
                     {
                     }
                     addr90:
                     BindingManager.executeBindings(this,"statsLayer",this.statsLayer);
                  }
               }
               _loc1_.right = 0;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.height = 100;
                  if(_loc3_)
                  {
                     _loc1_.initialized(this,"statsLayer");
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            this.statsLayer = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr90);
            }
         }
         return _loc1_;
      }
      
      private function _MainView_HUDBar1_i() : HUDBar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HUDBar = new HUDBar();
         if(_loc2_)
         {
            _loc1_.top = 10;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.id = "hudBar";
                  if(_loc2_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_ || Boolean(this))
                           {
                           }
                           §§goto(addr94);
                        }
                     }
                  }
               }
            }
            §§goto(addr88);
         }
         this.hudBar = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            addr88:
            BindingManager.executeBindings(this,"hudBar",this.hudBar);
            §§goto(addr94);
         }
         addr94:
         return _loc1_;
      }
      
      private function _MainView_QuestSideMenu1_i() : QuestSideMenu
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:QuestSideMenu = new QuestSideMenu();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.top = 50;
               if(!_loc2_)
               {
                  _loc1_.left = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "questSideInfoView";
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        addr79:
                        this.questSideInfoView = _loc1_;
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               BindingManager.executeBindings(this,"questSideInfoView",this.questSideInfoView);
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr79);
            }
         }
         return _loc1_;
      }
      
      private function _MainView_Group12_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.bottom = -1;
               if(_loc2_)
               {
               }
               §§goto(addr66);
            }
            _loc1_.mxmlContent = [this._MainView_MainMenuComponent1_i()];
            if(_loc2_)
            {
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr66);
            }
         }
         addr66:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _MainView_MainMenuComponent1_i() : MainMenuComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MainMenuComponent = new MainMenuComponent();
         if(!_loc2_)
         {
            _loc1_.visible = false;
            if(_loc3_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.id = "mainMenuComponent";
         if(!(_loc2_ && Boolean(_loc1_)))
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
               §§goto(addr64);
            }
         }
         addr59:
         this.mainMenuComponent = _loc1_;
         if(_loc3_)
         {
            addr64:
            BindingManager.executeBindings(this,"mainMenuComponent",this.mainMenuComponent);
         }
         return _loc1_;
      }
      
      private function _MainView_EmergencyTV1_i() : EmergencyTV
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:EmergencyTV = new EmergencyTV();
         if(_loc2_)
         {
            _loc1_.bottom = -4;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.left = 5;
               if(_loc3_)
               {
               }
               §§goto(addr68);
            }
            §§goto(addr46);
         }
         _loc1_.id = "emergencyTV";
         if(_loc2_)
         {
            addr46:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  addr63:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr78);
            }
            addr68:
            this.emergencyTV = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               addr78:
               BindingManager.executeBindings(this,"emergencyTV",this.emergencyTV);
            }
            return _loc1_;
         }
         §§goto(addr63);
      }
      
      private function _MainView_SpriteVisualElement5_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mouseEnabled = false;
            if(_loc3_ || _loc2_)
            {
               _loc1_.mouseChildren = false;
               if(_loc2_ && _loc3_)
               {
               }
            }
            _loc1_.initialized(this,"animationlayer");
            if(_loc2_)
            {
            }
            §§goto(addr81);
         }
         this.animationlayer = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            BindingManager.executeBindings(this,"animationlayer",this.animationlayer);
         }
         addr81:
         return _loc1_;
      }
      
      private function _MainView_UIComponent1_i() : UIComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:UIComponent = new UIComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.height = 50;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.width = 50;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.verticalCenter = 0;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr115:
                     BindingManager.executeBindings(this,"preloader_ui",this.preloader_ui);
                  }
                  §§goto(addr121);
               }
               addr100:
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr115);
            }
            _loc1_.addEventListener("initialize",this.__preloader_ui_initialize);
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.id = "preloader_ui";
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr100);
            }
         }
         this.preloader_ui = _loc1_;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr115);
         }
         addr121:
         return _loc1_;
      }
      
      public function __preloader_ui_initialize(param1:FlexEvent) : void
      {
      }
      
      private function _MainView_SpriteVisualElement6_i() : SpriteVisualElement
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SpriteVisualElement = new SpriteVisualElement();
         if(!_loc2_)
         {
            _loc1_.top = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.left = 0;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                  }
                  addr75:
                  BindingManager.executeBindings(this,"debug",this.debug);
               }
            }
            _loc1_.initialized(this,"debug");
            if(_loc3_)
            {
               this.debug = _loc1_;
               if(!_loc2_)
               {
                  §§goto(addr75);
               }
            }
         }
         return _loc1_;
      }
      
      private function _MainView_Group13_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.mouseEnabled = true;
            if(!_loc2_)
            {
               _loc1_.mouseChildren = true;
               if(_loc3_)
               {
                  _loc1_.id = "confirmationGroup";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr90);
               }
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
         }
         addr74:
         this.confirmationGroup = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            addr84:
            BindingManager.executeBindings(this,"confirmationGroup",this.confirmationGroup);
         }
         addr90:
         return _loc1_;
      }
      
      private function _MainView_Group14_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mouseEnabled = false;
            if(_loc2_ || _loc3_)
            {
               _loc1_.mouseChildren = false;
               if(!_loc3_)
               {
                  _loc1_.id = "uiInfolayerView";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr78);
               }
               §§goto(addr73);
            }
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            addr73:
            this.uiInfolayerView = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr78);
         }
         addr78:
         BindingManager.executeBindings(this,"uiInfolayerView",this.uiInfolayerView);
         return _loc1_;
      }
      
      private function _MainView_MouseAttachLayerView1_i() : MouseAttachLayerView
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MouseAttachLayerView = new MouseAttachLayerView();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.mouseEnabled = false;
            if(_loc2_ || _loc3_)
            {
            }
            addr88:
            this.mouseAttachLayer = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr98:
               BindingManager.executeBindings(this,"mouseAttachLayer",this.mouseAttachLayer);
            }
            §§goto(addr104);
         }
         _loc1_.mouseChildren = false;
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc3_)
               {
                  _loc1_.id = "mouseAttachLayer";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                        addr104:
                        return _loc1_;
                     }
                  }
               }
            }
            §§goto(addr88);
         }
         §§goto(addr98);
      }
      
      private function _MainView_QMConsole1_i() : QMConsole
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:QMConsole = new QMConsole();
         if(!_loc3_)
         {
            _loc1_.left = 5;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.right = 5;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               _loc1_.maxHeight = 530;
               §§goto(addr49);
            }
            _loc1_.top = 5;
            if(_loc2_ || _loc3_)
            {
               addr49:
               if(_loc3_)
               {
               }
               §§goto(addr81);
            }
            addr76:
            _loc1_.id = "qmConsole";
            if(!_loc3_)
            {
               addr81:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr86:
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                     addr113:
                     BindingManager.executeBindings(this,"qmConsole",this.qmConsole);
                  }
                  §§goto(addr119);
               }
               this.qmConsole = _loc1_;
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr113);
               }
               addr119:
               return _loc1_;
            }
            §§goto(addr113);
         }
         _loc1_.percentHeight = 20;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.visible = false;
            if(_loc2_)
            {
               §§goto(addr76);
            }
            §§goto(addr86);
         }
         §§goto(addr49);
      }
      
      public function ___MainView_SkinnableContainer1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.creationCompleteHandler();
         }
      }
      
      public function ___MainView_SkinnableContainer1_resize(param1:ResizeEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.syncStage(param1);
         }
      }
      
      private function _MainView_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_ || _loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_)
                  {
                     §§push(0);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Number
                        {
                           return fieldlayer.width;
                        },null,"infoandIconLayer.width");
                        if(!_loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_ && _loc1_)
                           {
                           }
                           addr162:
                           §§push(§§pop().§§slot[1]);
                           if(!_loc3_)
                           {
                              §§push(4);
                              if(_loc2_ || _loc3_)
                              {
                                 addr173:
                                 §§pop()[§§pop()] = new Binding(this,function():Number
                                 {
                                    return fieldlayer.width;
                                 },null,"uiInfolayerView.width");
                                 if(!(_loc3_ && _loc1_))
                                 {
                                    addr194:
                                    §§push(§§newactivation());
                                    if(_loc3_ && _loc3_)
                                    {
                                    }
                                    §§goto(addr215);
                                 }
                              }
                              addr206:
                              §§pop()[§§pop()] = new Binding(this,function():Number
                              {
                                 return fieldlayer.height;
                              },null,"uiInfolayerView.height");
                           }
                        }
                        addr91:
                        §§push(§§newactivation());
                        if(!_loc3_)
                        {
                           §§push(§§pop().§§slot[1]);
                           if(_loc2_ || Boolean(this))
                           {
                              §§push(2);
                              if(_loc2_ || _loc3_)
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():Number
                                 {
                                    return fieldlayer.width;
                                 },null,"confirmationGroup.width");
                                 if(_loc2_ || _loc1_)
                                 {
                                    §§push(§§newactivation());
                                    if(_loc2_)
                                    {
                                       §§push(§§pop().§§slot[1]);
                                       if(!_loc3_)
                                       {
                                          §§push(3);
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr206);
                                       }
                                    }
                                 }
                                 addr154:
                                 §§push(§§newactivation());
                                 if(_loc2_ || Boolean(this))
                                 {
                                 }
                              }
                           }
                           addr215:
                           return §§pop().§§slot[1];
                        }
                        §§goto(addr162);
                     }
                     §§pop()[§§pop()] = new Binding(this,function():Number
                     {
                        return fieldlayer.height;
                     },null,"confirmationGroup.height");
                     if(_loc2_ || Boolean(this))
                     {
                        §§goto(addr154);
                     }
                     §§goto(addr194);
                  }
                  addr205:
                  §§goto(addr206);
                  §§push(5);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc2_)
               {
                  §§goto(addr205);
               }
               §§goto(addr194);
            }
            addr213:
            §§goto(addr194);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc2_ || _loc3_)
         {
            §§push(1);
            if(_loc2_ || _loc1_)
            {
               §§pop()[§§pop()] = new Binding(this,function():Number
               {
                  return fieldlayer.height;
               },null,"infoandIconLayer.height");
               if(_loc2_ || _loc1_)
               {
                  §§goto(addr91);
               }
               §§goto(addr213);
            }
            §§goto(addr173);
         }
         §§goto(addr194);
      }
      
      [Bindable(event="propertyChange")]
      public function get animationlayer() : SpriteVisualElement
      {
         return this._1435677619animationlayer;
      }
      
      public function set animationlayer(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1435677619animationlayer;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1435677619animationlayer = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"animationlayer",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundLayer() : SpriteVisualElement
      {
         return this._1295031491backgroundLayer;
      }
      
      public function set backgroundLayer(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1295031491backgroundLayer;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr36:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     addr42:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundLayer",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1295031491backgroundLayer = param1;
         if(!_loc4_)
         {
            §§goto(addr36);
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get bonusDaySideMenu() : BonusDaySideMenu
      {
         return this._363462003bonusDaySideMenu;
      }
      
      public function set bonusDaySideMenu(param1:BonusDaySideMenu) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._363462003bonusDaySideMenu;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._363462003bonusDaySideMenu = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bonusDaySideMenu",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get citySquareSideMenu() : CitySquareSideMenu
      {
         return this._1829289506citySquareSideMenu;
      }
      
      public function set citySquareSideMenu(param1:CitySquareSideMenu) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1829289506citySquareSideMenu;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1829289506citySquareSideMenu = param1;
                  if(_loc4_ || _loc3_)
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"citySquareSideMenu",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get confirmationGroup() : Group
      {
         return this._1252512586confirmationGroup;
      }
      
      public function set confirmationGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1252512586confirmationGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1252512586confirmationGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"confirmationGroup",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get debug() : SpriteVisualElement
      {
         return this._95458899debug;
      }
      
      public function set debug(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._95458899debug;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._95458899debug = param1;
                  if(_loc4_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"debug",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get dropIconsAnimation() : SpriteVisualElement
      {
         return this._1060074073dropIconsAnimation;
      }
      
      public function set dropIconsAnimation(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1060074073dropIconsAnimation;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1060074073dropIconsAnimation = param1;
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dropIconsAnimation",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get emergencyTV() : EmergencyTV
      {
         return this._2113777619emergencyTV;
      }
      
      public function set emergencyTV(param1:EmergencyTV) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2113777619emergencyTV;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._2113777619emergencyTV = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"emergencyTV",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get featuredEventSideMenu() : FeaturedEventSideMenu
      {
         return this._822511234featuredEventSideMenu;
      }
      
      public function set featuredEventSideMenu(param1:FeaturedEventSideMenu) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._822511234featuredEventSideMenu;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._822511234featuredEventSideMenu = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"featuredEventSideMenu",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get fieldlayer() : SpriteVisualElement
      {
         return this._588300439fieldlayer;
      }
      
      public function set fieldlayer(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._588300439fieldlayer;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._588300439fieldlayer = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"fieldlayer",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hudBar() : HUDBar
      {
         return this._1206437988hudBar;
      }
      
      public function set hudBar(param1:HUDBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1206437988hudBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1206437988hudBar = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hudBar",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get infoandIconLayer() : Group
      {
         return this._15981585infoandIconLayer;
      }
      
      public function set infoandIconLayer(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._15981585infoandIconLayer;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._15981585infoandIconLayer = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoandIconLayer",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get inventoryTopBarView() : Group
      {
         return this._1590589631inventoryTopBarView;
      }
      
      public function set inventoryTopBarView(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1590589631inventoryTopBarView;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventoryTopBarView",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._1590589631inventoryTopBarView = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get mainMenuComponent() : MainMenuComponent
      {
         return this._1127858469mainMenuComponent;
      }
      
      public function set mainMenuComponent(param1:MainMenuComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1127858469mainMenuComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainMenuComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._1127858469mainMenuComponent = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get modalCover() : Group
      {
         return this._1470952182modalCover;
      }
      
      public function set modalCover(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1470952182modalCover;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1470952182modalCover = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"modalCover",_loc2_,param1));
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get modalCoverTop() : Group
      {
         return this._414951403modalCoverTop;
      }
      
      public function set modalCoverTop(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._414951403modalCoverTop;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._414951403modalCoverTop = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"modalCoverTop",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get mouseAttachLayer() : MouseAttachLayerView
      {
         return this._1625777113mouseAttachLayer;
      }
      
      public function set mouseAttachLayer(param1:MouseAttachLayerView) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1625777113mouseAttachLayer;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1625777113mouseAttachLayer = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mouseAttachLayer",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get patrolSideMenu() : PatrolSideMenu
      {
         return this._2071765566patrolSideMenu;
      }
      
      public function set patrolSideMenu(param1:PatrolSideMenu) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2071765566patrolSideMenu;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2071765566patrolSideMenu = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"patrolSideMenu",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get popupContainer() : Group
      {
         return this._450167499popupContainer;
      }
      
      public function set popupContainer(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._450167499popupContainer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._450167499popupContainer = param1;
                  if(_loc4_ || Boolean(this))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"popupContainer",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get popupContainerTop() : Group
      {
         return this._2051980320popupContainerTop;
      }
      
      public function set popupContainerTop(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2051980320popupContainerTop;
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
         this._2051980320popupContainerTop = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"popupContainerTop",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get popupStackContainer() : Group
      {
         return this._779330213popupStackContainer;
      }
      
      public function set popupStackContainer(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._779330213popupStackContainer;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"popupStackContainer",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._779330213popupStackContainer = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get popupStackContainerTop() : Group
      {
         return this._1566742416popupStackContainerTop;
      }
      
      public function set popupStackContainerTop(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1566742416popupStackContainerTop;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this._1566742416popupStackContainerTop = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"popupStackContainerTop",_loc2_,param1));
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get preloader_ui() : UIComponent
      {
         return this._1605401341preloader_ui;
      }
      
      public function set preloader_ui(param1:UIComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1605401341preloader_ui;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1605401341preloader_ui = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"preloader_ui",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get qmConsole() : QMConsole
      {
         return this._1225037723qmConsole;
      }
      
      public function set qmConsole(param1:QMConsole) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1225037723qmConsole;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1225037723qmConsole = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"qmConsole",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get questSideInfoView() : QuestSideMenu
      {
         return this._985870572questSideInfoView;
      }
      
      public function set questSideInfoView(param1:QuestSideMenu) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._985870572questSideInfoView;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._985870572questSideInfoView = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"questSideInfoView",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rentCollectorSideView() : RentCollectorSideMenu
      {
         return this._457243152rentCollectorSideView;
      }
      
      public function set rentCollectorSideView(param1:RentCollectorSideMenu) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._457243152rentCollectorSideView;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr43:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rentCollectorSideView",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._457243152rentCollectorSideView = param1;
         if(_loc3_)
         {
            §§goto(addr43);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get settingBar() : SettingsBarView
      {
         return this._3959901settingBar;
      }
      
      public function set settingBar(param1:SettingsBarView) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3959901settingBar;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._3959901settingBar = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"settingBar",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get statsLayer() : SpriteVisualElement
      {
         return this._155134962statsLayer;
      }
      
      public function set statsLayer(param1:SpriteVisualElement) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._155134962statsLayer;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._155134962statsLayer = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"statsLayer",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerView() : Group
      {
         return this._491527052uiInfolayerView;
      }
      
      public function set uiInfolayerView(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._491527052uiInfolayerView;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerView",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._491527052uiInfolayerView = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         addr68:
      }
   }
}

