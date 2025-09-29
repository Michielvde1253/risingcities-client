package net.bigpoint.cityrama.view.assistants.ui.components
{
   import com.greensock.TweenMax;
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
   import mx.styles.*;
   import net.bigpoint.cityrama.model.friends.vo.TabsVo;
   import net.bigpoint.cityrama.view.assistants.ui.skins.RentCollectorOffersSkin;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PaperPopupWindow;
   import net.bigpoint.cityrama.view.common.skins.TabbedPaperPopupSkin;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class RentCollectorLayer extends PaperPopupWindow implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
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
      
      public var _RentCollectorLayer_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var _800887486flavourText:LocaLabel;
      
      private var _1221270899header:LocaLabel;
      
      private var _1161933810headerGroup:Group;
      
      private var _750244439packList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ArrayCollection;
      
      private var _isDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function RentCollectorLayer()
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
            if(_loc3_ || _loc2_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc3_ || _loc1_)
               {
                  addr110:
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = [];
                  if(_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc3_)
                        {
                           if(_watcherSetupUtil == null)
                           {
                              if(_loc3_)
                              {
                                 addr273:
                                 §§push(§§newactivation());
                                 if(!_loc4_)
                                 {
                                    addr131:
                                    §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_assistants_ui_components_RentCollectorLayerWatcherSetupUtil");
                                    if(!(_loc4_ && Boolean(this)))
                                    {
                                       §§push(§§newactivation());
                                       if(_loc3_ || _loc2_)
                                       {
                                       }
                                    }
                                    addr186:
                                    mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                    if(_loc3_ || _loc2_)
                                    {
                                    }
                                    this.showBackButton = false;
                                    if(_loc3_ || _loc1_)
                                    {
                                       addr235:
                                       this.mxmlContentFactory = new DeferredInstanceFromFunction(this._RentCollectorLayer_Array1_c);
                                       if(!(_loc4_ && _loc2_))
                                       {
                                          addr248:
                                          this.addEventListener("initialize",this.___RentCollectorLayer_PaperPopupWindow1_initialize);
                                          if(_loc4_ && _loc1_)
                                          {
                                          }
                                       }
                                       addr272:
                                       §§push(§§newactivation());
                                    }
                                 }
                                 §§pop().§§slot[4] = 0;
                              }
                              addr260:
                              this.addEventListener("creationComplete",this.___RentCollectorLayer_PaperPopupWindow1_creationComplete);
                              if(!(_loc4_ && _loc2_))
                              {
                                 §§goto(addr272);
                              }
                           }
                        }
                        addr276:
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
                                       if(!(_loc3_ || _loc2_))
                                       {
                                          continue loop0;
                                       }
                                       §§push(§§newactivation());
                                       if(!(_loc3_ || _loc2_))
                                       {
                                          continue loop1;
                                       }
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc4_)
                                       {
                                          break;
                                       }
                                       §§push(uint(§§pop() + 1));
                                       if(!_loc3_)
                                       {
                                          break;
                                       }
                                       §§push(§§newactivation());
                                       if(_loc4_)
                                       {
                                          continue;
                                       }
                                       §§pop().§§slot[4] = §§pop();
                                       if(_loc3_ || _loc3_)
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
                     §§pop().§§slot[5]["init"](null);
                     if(_loc4_)
                     {
                     }
                     §§goto(addr248);
                  }
                  addr170:
                  _watcherSetupUtil.setup(this,function(param1:String):*
                  {
                     return target[param1];
                  },function(param1:String):*
                  {
                     return RentCollectorLayer[param1];
                  },bindings,watchers);
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr186);
               }
               mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
               if(!_loc4_)
               {
                  §§goto(addr186);
               }
               §§goto(addr272);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && _loc1_))
            {
               this.mx_internal::_bindings = [];
               if(_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                        }
                        §§goto(addr235);
                     }
                     super();
                     if(_loc3_)
                     {
                        mx_internal::_document = this;
                        if(_loc3_ || _loc1_)
                        {
                        }
                        §§goto(addr276);
                     }
                     §§goto(addr260);
                  }
                  §§push(§§newactivation());
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr131);
               }
               §§goto(addr170);
            }
            §§goto(addr131);
         }
         §§pop().§§slot[1] = this._RentCollectorLayer_bindingsSetup();
         if(!_loc4_)
         {
            §§push(§§newactivation());
            if(!_loc4_)
            {
               §§goto(addr110);
            }
            §§goto(addr273);
         }
         §§goto(addr235);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            RentCollectorLayer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var factory:IFlexModuleFactory;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         factory = param1;
         if(_loc4_)
         {
            super.moduleFactory = factory;
            if(_loc3_)
            {
            }
            §§goto(addr61);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc4_)
            {
               return;
            }
            §§goto(addr61);
         }
         else
         {
            this.__moduleFactoryInitialized = true;
            if(!_loc3_)
            {
               addr61:
               if(!this.styleDeclaration)
               {
                  if(_loc4_ || _loc2_)
                  {
                     this.styleDeclaration = new CSSStyleDeclaration(null,styleManager);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr83);
                  }
               }
               this.styleDeclaration.defaultFactory = function():void
               {
                  this.skinClass = TabbedPaperPopupSkin;
               };
               §§goto(addr83);
            }
         }
         addr83:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function addTab(param1:FlexEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            TweenMax.to(this,1,{"glowFilter":{
               "color":14140033,
               "alpha":1,
               "blurX":32,
               "blurY":32,
               "strength":1.8
            }});
         }
         var _loc2_:TabsVo = new TabsVo();
         if(_loc3_ || Boolean(this))
         {
            _loc2_.styleName = "currency";
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               _loc2_.tabLabel = LocaUtils.getString("rcl.misc.rentCollector","rcl.misc.rentCollector.name.capital");
               if(_loc3_ || Boolean(param1))
               {
               }
               §§goto(addr95);
            }
            §§goto(addr85);
         }
         _loc2_.enabled = true;
         if(!_loc4_)
         {
            addr85:
            _loc2_.hasNews = false;
            if(_loc4_ && _loc3_)
            {
            }
            §§goto(addr95);
         }
         addr95:
         this.tabData = new ArrayCollection([_loc2_]);
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.header.text = LocaUtils.getString("rcl.misc.rentCollector","rcl.misc.rentCollector.name.capital");
            if(_loc3_ || Boolean(this))
            {
               this.flavourText.text = LocaUtils.getString("rcl.booklayer.rentCollector","rcl.booklayer.rentCollector.flavour");
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(_loc1_)
            {
               §§push(Boolean(this._data));
               if(_loc1_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(_loc1_ || Boolean(this))
                     {
                        §§pop();
                        if(_loc1_ || Boolean(this))
                        {
                           §§push(this._isDirty);
                           if(_loc1_ || _loc2_)
                           {
                           }
                        }
                        §§goto(addr83);
                     }
                     §§push(§§pop());
                  }
               }
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     this._isDirty = false;
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§goto(addr83);
            }
         }
         this.packList.dataProvider = this._data;
         addr83:
      }
      
      public function set data(param1:ArrayCollection) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            if(RandomUtilities.isUnEqual(this._data,param1))
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr53);
         }
         this._data = param1;
         if(!_loc2_)
         {
            this._isDirty = true;
            if(_loc3_ || _loc3_)
            {
               invalidateProperties();
            }
         }
         addr53:
      }
      
      private function _RentCollectorLayer_Array1_c() : Array
      {
         return [this._RentCollectorLayer_VGroup1_c()];
      }
      
      private function _RentCollectorLayer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.verticalAlign = "top";
               if(_loc2_)
               {
                  _loc1_.top = -18;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr111);
               }
            }
            addr106:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr111);
               }
            }
            §§goto(addr111);
         }
         _loc1_.gap = 0;
         if(!_loc3_)
         {
            _loc1_.left = -6;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.right = -3;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._RentCollectorLayer_Group1_i(),this._RentCollectorLayer_HGroup2_c(),this._RentCollectorLayer_Group2_c(),this._RentCollectorLayer_List1_i()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr111);
               }
            }
            addr111:
            _loc1_.document = this;
            return _loc1_;
         }
         §§goto(addr106);
      }
      
      private function _RentCollectorLayer_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._RentCollectorLayer_BlueBarComponent1_c(),this._RentCollectorLayer_HGroup1_c(),this._RentCollectorLayer_BriskImageDynaLib1_i()];
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "headerGroup";
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               addr90:
               this.headerGroup = _loc1_;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr106);
            }
            §§goto(addr100);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            addr100:
            BindingManager.executeBindings(this,"headerGroup",this.headerGroup);
            addr106:
            return _loc1_;
         }
         §§goto(addr90);
      }
      
      private function _RentCollectorLayer_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_)
         {
            _loc1_.percentWidth = 80;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 32;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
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
      
      private function _RentCollectorLayer_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 80;
            if(_loc3_ || _loc2_)
            {
               _loc1_.height = 32;
               if(_loc2_)
               {
               }
               §§goto(addr86);
            }
            §§goto(addr74);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  addr74:
                  _loc1_.mxmlContent = [this._RentCollectorLayer_LocaLabel1_i()];
                  if(!_loc2_)
                  {
                     addr81:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           §§goto(addr86);
                        }
                     }
                  }
                  §§goto(addr86);
               }
            }
            §§goto(addr81);
         }
         addr86:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _RentCollectorLayer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.styleName = "StatusBarStyle";
            if(!_loc3_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.verticalCenter = -2;
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.id = "header";
                     if(_loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  addr83:
                  BindingManager.executeBindings(this,"header",this.header);
               }
            }
            this.header = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr83);
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorLayer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.top = -8;
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_rentCollector";
               if(_loc3_)
               {
               }
            }
            _loc1_.dynaBmpSourceName = "collector_active_icon";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.measuredHeight = 32;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "_RentCollectorLayer_BriskImageDynaLib1";
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               addr84:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr89:
                  this._RentCollectorLayer_BriskImageDynaLib1 = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr100);
               }
               BindingManager.executeBindings(this,"_RentCollectorLayer_BriskImageDynaLib1",this._RentCollectorLayer_BriskImageDynaLib1);
               addr100:
               return _loc1_;
            }
         }
         §§goto(addr89);
      }
      
      private function _RentCollectorLayer_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 82;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.height = 36;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalAlign = "middle";
                  if(_loc3_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                        _loc1_.mxmlContent = [this._RentCollectorLayer_LocaLabel2_i()];
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorLayer_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.styleName = "twelveFlavourText";
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "flavourText";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                        addr74:
                        this.flavourText = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     §§goto(addr74);
                  }
               }
            }
            BindingManager.executeBindings(this,"flavourText",this.flavourText);
         }
         return _loc1_;
      }
      
      private function _RentCollectorLayer_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 2;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _RentCollectorLayer_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.itemRenderer = this._RentCollectorLayer_ClassFactory1_c();
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr86:
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               _loc1_.setStyle("skinClass",RentCollectorOffersSkin);
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.id = "packList";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§goto(addr86);
                        }
                     }
                  }
               }
               §§goto(addr107);
            }
            this.packList = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr107);
         }
         BindingManager.executeBindings(this,"packList",this.packList);
         addr107:
         return _loc1_;
      }
      
      private function _RentCollectorLayer_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.generator = RentCollectorOffersItemRenderer;
         }
         return _loc1_;
      }
      
      public function ___RentCollectorLayer_PaperPopupWindow1_initialize(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.addTab(param1);
         }
      }
      
      public function ___RentCollectorLayer_PaperPopupWindow1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _RentCollectorLayer_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(!(_loc2_ && _loc2_))
            {
               §§push(§§newactivation());
               if(_loc2_ && _loc1_)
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
         if(!(_loc2_ && _loc2_))
         {
            §§pop()[0] = new Binding(this,function():Number
            {
               return header.x;
            },null,"_RentCollectorLayer_BriskImageDynaLib1.x");
            §§goto(addr69);
         }
         §§goto(addr71);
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._800887486flavourText = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc4_)
               {
                  §§goto(addr54);
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : LocaLabel
      {
         return this._1221270899header;
      }
      
      public function set header(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1221270899header;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     addr59:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1221270899header = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         §§goto(addr59);
      }
      
      [Bindable(event="propertyChange")]
      public function get headerGroup() : Group
      {
         return this._1161933810headerGroup;
      }
      
      public function set headerGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1161933810headerGroup;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._1161933810headerGroup = param1;
         if(!_loc3_)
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
      public function get packList() : List
      {
         return this._750244439packList;
      }
      
      public function set packList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._750244439packList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._750244439packList = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packList",_loc2_,param1));
         addr68:
      }
   }
}

