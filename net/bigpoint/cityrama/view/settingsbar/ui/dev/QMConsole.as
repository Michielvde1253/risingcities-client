package net.bigpoint.cityrama.view.settingsbar.ui.dev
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
   import mx.controls.ProgressBar;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.graphics.GradientEntry;
   import mx.graphics.LinearGradient;
   import mx.graphics.LinearGradientStroke;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.skins.DebugBoxSkin;
   import spark.components.Button;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.RichEditableText;
   import spark.components.Scroller;
   import spark.components.SkinnableContainer;
   import spark.components.TextInput;
   import spark.components.ToggleButton;
   import spark.components.VGroup;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class QMConsole extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _QMConsole_VGroup2:VGroup;
      
      public var _QMConsole_VGroup3:VGroup;
      
      public var _QMConsole_VGroup4:VGroup;
      
      private var _1665131364cleanBoulder:Button;
      
      private var _412894224compareBags:ToggleButton;
      
      private var _951510359console:RichEditableText;
      
      private var _1995998646constructAll:Button;
      
      private var _768939741divInventoryButton:Button;
      
      private var _390042577divResourceButton:ToggleButton;
      
      private var _235254679inagurateAll:Button;
      
      private var _64239424inventorySnapshot:ToggleButton;
      
      private var _1131509414progressBar:ProgressBar;
      
      private var _762537260repairAll:Button;
      
      private var _1529240512showFeatrueDebug:ToggleButton;
      
      private var _1509476196showmacros:ToggleButton;
      
      private var _1881524610showwheel:ToggleButton;
      
      private var _809744082traceFeatureStats:ToggleButton;
      
      private var _1450144975unlockAllExpansions:Button;
      
      private var _2021615751usewheelbuff:ToggleButton;
      
      private var _1413042176wheelSniffer:Button;
      
      private var _1668363766wheelspins:TextInput;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function QMConsole()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[3] = §§pop();
               if(_loc4_ || _loc3_)
               {
                  addr92:
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[1] = this._QMConsole_bindingsSetup();
                  if(!(_loc3_ && _loc3_))
                  {
                     addr103:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                     }
                     addr164:
                     §§pop().§§slot[5]["init"](null);
                     if(!(_loc3_ && _loc2_))
                     {
                        addr181:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return QMConsole[param1];
                        },bindings,watchers);
                        if(!(_loc3_ && _loc1_))
                        {
                           addr197:
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(_loc4_)
                           {
                              addr214:
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc3_ && _loc2_)
                              {
                              }
                           }
                        }
                        addr246:
                        this.maxHeight = 530;
                        if(!(_loc3_ && _loc1_))
                        {
                           addr256:
                           this.mxmlContent = [this._QMConsole_SkinnableContainer1_c()];
                           if(_loc4_ || Boolean(this))
                           {
                           }
                        }
                     }
                     this.percentWidth = 100;
                     if(_loc4_ || _loc1_)
                     {
                        §§goto(addr246);
                     }
                  }
                  i = 0;
               }
               addr272:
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
                           if(!(_loc4_ || _loc1_))
                           {
                              break;
                           }
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                              §§push(§§pop().§§slot[4]);
                              if(_loc4_)
                              {
                                 §§push(uint(§§pop() + 1));
                                 if(_loc3_ && _loc3_)
                                 {
                                    continue loop2;
                                 }
                              }
                              §§push(§§newactivation());
                              if(!(_loc3_ && _loc2_))
                              {
                                 §§pop().§§slot[4] = §§pop();
                                 if(_loc3_)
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
            §§pop().§§slot[5] = §§pop();
            if(!_loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc2_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc4_ || Boolean(this))
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(!_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(!_loc3_)
                        {
                           super();
                           if(!(_loc3_ && _loc1_))
                           {
                              mx_internal::_document = this;
                              if(_loc4_)
                              {
                                 §§push(§§newactivation());
                                 if(!_loc3_)
                                 {
                                    §§goto(addr92);
                                 }
                              }
                              addr134:
                              §§push(§§newactivation());
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_settingsbar_ui_dev_QMConsoleWatcherSetupUtil");
                                 if(_loc4_ || _loc3_)
                                 {
                                 }
                              }
                              §§goto(addr164);
                           }
                           §§goto(addr197);
                        }
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                           §§goto(addr164);
                        }
                        §§goto(addr92);
                     }
                     §§goto(addr103);
                  }
                  §§goto(addr272);
               }
               §§goto(addr256);
            }
            §§goto(addr181);
         }
         §§pop().§§slot[2] = [];
         if(!_loc3_)
         {
            §§push(§§newactivation());
            if(_loc4_ || _loc2_)
            {
               §§pop().§§slot[3] = this;
               if(_loc3_)
               {
               }
               §§goto(addr197);
            }
            §§goto(addr92);
         }
         if(_watcherSetupUtil == null)
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr134);
            }
            §§goto(addr214);
         }
         §§goto(addr181);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            QMConsole._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr48);
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      public function trace(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.console.text = this.console.text + "\n" + param1;
         }
      }
      
      private function button1_clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.console.text = "";
         }
      }
      
      private function _QMConsole_SkinnableContainer1_c() : SkinnableContainer
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SkinnableContainer = new SkinnableContainer();
         if(!_loc2_)
         {
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._QMConsole_Array2_c);
            if(_loc3_)
            {
               _loc1_.setStyle("skinClass",DebugBoxSkin);
               if(_loc3_ || _loc2_)
               {
               }
               addr58:
               _loc1_.document = this;
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr58);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _QMConsole_Array2_c() : Array
      {
         return [this._QMConsole_VGroup1_c()];
      }
      
      private function _QMConsole_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.maxHeight = 530;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._QMConsole_Group2_c(),this._QMConsole_HGroup1_c(),this._QMConsole_HGroup2_c(),this._QMConsole_VGroup2_i(),this._QMConsole_VGroup3_i(),this._QMConsole_VGroup4_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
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
      
      private function _QMConsole_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.minHeight = 20;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr86);
         }
         _loc1_.maxHeight = 530;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._QMConsole_Rect1_c(),this._QMConsole_Scroller1_c()];
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _QMConsole_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(_loc3_)
         {
            _loc1_.top = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.bottom = 0;
               if(_loc3_)
               {
                  _loc1_.left = 0;
                  if(_loc3_)
                  {
                     _loc1_.right = 0;
                     if(!_loc2_)
                     {
                        _loc1_.radiusX = 4;
                        if(_loc3_)
                        {
                           _loc1_.radiusY = 4;
                           if(_loc3_ || _loc3_)
                           {
                              _loc1_.stroke = this._QMConsole_LinearGradientStroke1_c();
                              if(_loc3_)
                              {
                              }
                           }
                           _loc1_.fill = this._QMConsole_LinearGradient1_c();
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                     }
                  }
               }
            }
            _loc1_.initialized(this,null);
         }
         return _loc1_;
      }
      
      private function _QMConsole_LinearGradientStroke1_c() : LinearGradientStroke
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LinearGradientStroke = new LinearGradientStroke();
         if(!_loc2_)
         {
            _loc1_.weight = 1;
         }
         return _loc1_;
      }
      
      private function _QMConsole_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LinearGradient = new LinearGradient();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.entries = [this._QMConsole_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _QMConsole_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.alpha = 1;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr44);
         }
         _loc1_.color = 16777215;
         addr44:
         return _loc1_;
      }
      
      private function _QMConsole_Scroller1_c() : Scroller
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Scroller = new Scroller();
         if(!_loc2_)
         {
            _loc1_.maxHeight = 430;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_)
               {
               }
               §§goto(addr68);
            }
            _loc1_.viewport = this._QMConsole_RichEditableText1_i();
            if(_loc3_)
            {
            }
            §§goto(addr68);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr68:
         return _loc1_;
      }
      
      private function _QMConsole_RichEditableText1_i() : RichEditableText
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RichEditableText = new RichEditableText();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.selectable = true;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr46:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr78:
                     BindingManager.executeBindings(this,"console",this.console);
                  }
               }
               this.console = _loc1_;
               if(_loc2_ || _loc3_)
               {
                  §§goto(addr78);
               }
            }
            return _loc1_;
         }
         _loc1_.id = "console";
         if(_loc2_)
         {
            §§goto(addr46);
         }
         §§goto(addr78);
      }
      
      private function _QMConsole_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._QMConsole_Button1_c(),this._QMConsole_ToggleButton1_i(),this._QMConsole_ToggleButton2_i(),this._QMConsole_ToggleButton3_i(),this._QMConsole_ToggleButton4_i()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         addr62:
         return _loc1_;
      }
      
      private function _QMConsole_Button1_c() : Button
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Button = new Button();
         if(_loc3_)
         {
            _loc1_.label = "clear console";
            if(_loc3_)
            {
               _loc1_.addEventListener("click",this.___QMConsole_Button1_click);
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      public function ___QMConsole_Button1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.button1_clickHandler(param1);
         }
      }
      
      private function _QMConsole_ToggleButton1_i() : ToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ToggleButton = new ToggleButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.label = "wheel";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.id = "showwheel";
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr73);
               }
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr73);
            }
         }
         BindingManager.executeBindings(this,"showwheel",this.showwheel);
         addr73:
         this.showwheel = _loc1_;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _QMConsole_ToggleButton2_i() : ToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ToggleButton = new ToggleButton();
         if(_loc2_)
         {
            _loc1_.label = "fielditem macros";
            if(!_loc3_)
            {
               _loc1_.id = "showmacros";
               if(!(_loc3_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr58:
                  this.showmacros = _loc1_;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               §§goto(addr74);
            }
            BindingManager.executeBindings(this,"showmacros",this.showmacros);
            §§goto(addr74);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr58);
         }
         addr74:
         return _loc1_;
      }
      
      private function _QMConsole_ToggleButton3_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(_loc3_)
         {
            _loc1_.label = "feature feature";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.id = "showFeatrueDebug";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     addr74:
                     BindingManager.executeBindings(this,"showFeatrueDebug",this.showFeatrueDebug);
                  }
               }
               addr69:
               this.showFeatrueDebug = _loc1_;
               if(_loc3_)
               {
                  §§goto(addr74);
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr69);
            }
         }
         return _loc1_;
      }
      
      private function _QMConsole_ToggleButton4_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!_loc2_)
         {
            _loc1_.toolTip = "Enable=take snapshot, disable = compare";
            if(_loc3_)
            {
               _loc1_.label = "ResourceSnapshot";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "divResourceButton";
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr85);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr85);
         }
         this.divResourceButton = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            BindingManager.executeBindings(this,"divResourceButton",this.divResourceButton);
         }
         addr85:
         return _loc1_;
      }
      
      private function _QMConsole_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.visible = false;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.includeInLayout = false;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._QMConsole_ToggleButton5_i(),this._QMConsole_Button2_i()];
                  if(_loc3_)
                  {
                  }
                  addr62:
                  _loc1_.document = this;
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr62);
               }
            }
         }
         return _loc1_;
      }
      
      private function _QMConsole_ToggleButton5_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(_loc3_)
         {
            _loc1_.label = "Inventory Snapshot";
            if(_loc3_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.id = "inventorySnapshot";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
            §§goto(addr59);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr59);
         }
         addr59:
         this.inventorySnapshot = _loc1_;
         if(_loc3_ || _loc2_)
         {
            addr69:
            BindingManager.executeBindings(this,"inventorySnapshot",this.inventorySnapshot);
         }
         return _loc1_;
      }
      
      private function _QMConsole_Button2_i() : Button
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Button = new Button();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.label = "Inventory Div";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "divInventoryButton";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_ && _loc3_)
                        {
                        }
                        §§goto(addr79);
                     }
                  }
                  this.divInventoryButton = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr79);
               }
            }
         }
         BindingManager.executeBindings(this,"divInventoryButton",this.divInventoryButton);
         addr79:
         return _loc1_;
      }
      
      private function _QMConsole_VGroup2_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._QMConsole_HGroup3_c()];
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "_QMConsole_VGroup2";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               addr75:
               BindingManager.executeBindings(this,"_QMConsole_VGroup2",this._QMConsole_VGroup2);
            }
            this._QMConsole_VGroup2 = _loc1_;
            if(_loc2_ || _loc3_)
            {
               §§goto(addr75);
            }
         }
         return _loc1_;
      }
      
      private function _QMConsole_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._QMConsole_Button3_i(),this._QMConsole_Button4_i(),this._QMConsole_Button5_i(),this._QMConsole_Button6_i(),this._QMConsole_Button7_i()];
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _QMConsole_Button3_i() : Button
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Button = new Button();
         if(_loc3_ || _loc3_)
         {
            _loc1_.toolTip = "Will remove all Boulder !!";
            if(!_loc2_)
            {
               _loc1_.label = "kill Boulder";
               if(_loc3_)
               {
                  _loc1_.id = "cleanBoulder";
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               this.cleanBoulder = _loc1_;
               if(_loc3_)
               {
                  BindingManager.executeBindings(this,"cleanBoulder",this.cleanBoulder);
               }
            }
         }
         return _loc1_;
      }
      
      private function _QMConsole_Button4_i() : Button
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Button = new Button();
         if(!_loc3_)
         {
            _loc1_.toolTip = "Will inagureate all residentials with workers!!";
            if(!_loc3_)
            {
               _loc1_.label = "inagurate all";
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "inagurateAll";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
               }
               addr78:
               BindingManager.executeBindings(this,"inagurateAll",this.inagurateAll);
            }
            §§goto(addr84);
         }
         this.inagurateAll = _loc1_;
         if(_loc2_ || _loc3_)
         {
            §§goto(addr78);
         }
         addr84:
         return _loc1_;
      }
      
      private function _QMConsole_Button5_i() : Button
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Button = new Button();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.toolTip = "Will insta construct all buildings!";
            if(_loc3_)
            {
               _loc1_.label = "finish construction";
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr74);
            }
            addr57:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr74:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr79:
                     this.constructAll = _loc1_;
                     if(!(_loc2_ && Boolean(this)))
                     {
                        BindingManager.executeBindings(this,"constructAll",this.constructAll);
                     }
                  }
                  return _loc1_;
               }
            }
            §§goto(addr79);
         }
         _loc1_.id = "constructAll";
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr57);
         }
         §§goto(addr79);
      }
      
      private function _QMConsole_Button6_i() : Button
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Button = new Button();
         if(_loc3_)
         {
            _loc1_.toolTip = "Will repair all failed emergencies!";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.label = "repair all";
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr90);
            }
            §§goto(addr52);
         }
         _loc1_.id = "repairAll";
         if(_loc3_)
         {
            §§goto(addr52);
         }
         addr52:
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr84);
            }
         }
         this.repairAll = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            addr84:
            BindingManager.executeBindings(this,"repairAll",this.repairAll);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      private function _QMConsole_Button7_i() : Button
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Button = new Button();
         if(!_loc2_)
         {
            _loc1_.toolTip = "Will buy all expansions!";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.label = "unlock expansions";
               if(!_loc2_)
               {
                  _loc1_.id = "unlockAllExpansions";
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr74);
               }
               addr64:
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr74);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr64);
               }
            }
            §§goto(addr74);
         }
         BindingManager.executeBindings(this,"unlockAllExpansions",this.unlockAllExpansions);
         addr74:
         this.unlockAllExpansions = _loc1_;
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _QMConsole_VGroup3_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._QMConsole_HGroup4_c()];
            if(_loc2_)
            {
               _loc1_.id = "_QMConsole_VGroup3";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr60:
                  this._QMConsole_VGroup3 = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§goto(addr60);
               }
            }
            §§goto(addr71);
         }
         BindingManager.executeBindings(this,"_QMConsole_VGroup3",this._QMConsole_VGroup3);
         addr71:
         return _loc1_;
      }
      
      private function _QMConsole_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._QMConsole_ToggleButton6_i()];
            if(_loc3_)
            {
            }
            §§goto(addr41);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr41:
         return _loc1_;
      }
      
      private function _QMConsole_ToggleButton6_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!_loc2_)
         {
            _loc1_.toolTip = "Will trace all unlokced features";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.label = "trace features";
               if(_loc3_)
               {
                  _loc1_.id = "traceFeatureStats";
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
                        }
                     }
                  }
                  addr79:
                  BindingManager.executeBindings(this,"traceFeatureStats",this.traceFeatureStats);
               }
            }
            this.traceFeatureStats = _loc1_;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr79);
            }
         }
         return _loc1_;
      }
      
      private function _QMConsole_VGroup4_i() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._QMConsole_HGroup5_c(),this._QMConsole_ProgressBar1_i()];
            if(!_loc3_)
            {
               _loc1_.id = "_QMConsole_VGroup4";
               if(_loc2_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr67);
         }
         addr67:
         this._QMConsole_VGroup4 = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"_QMConsole_VGroup4",this._QMConsole_VGroup4);
         }
         return _loc1_;
      }
      
      private function _QMConsole_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._QMConsole_TextInput1_i(),this._QMConsole_ToggleButton7_i(),this._QMConsole_ToggleButton8_i(),this._QMConsole_Button8_i()];
            if(_loc2_)
            {
            }
            §§goto(addr44);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr44);
            }
         }
         addr44:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _QMConsole_TextInput1_i() : TextInput
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TextInput = new TextInput();
         if(_loc3_ || _loc3_)
         {
            _loc1_.toolTip = "Enter amount of desired spins";
            if(_loc3_)
            {
               _loc1_.restrict = "1234567890";
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
            addr69:
            this.wheelspins = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.id = "wheelspins";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr69);
         }
         addr74:
         BindingManager.executeBindings(this,"wheelspins",this.wheelspins);
         return _loc1_;
      }
      
      private function _QMConsole_ToggleButton7_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.toolTip = "Use Bonus Wheel?";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.label = "buff";
               if(!_loc2_)
               {
                  _loc1_.id = "usewheelbuff";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     addr79:
                     this.usewheelbuff = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr90);
            }
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr79);
            }
         }
         BindingManager.executeBindings(this,"usewheelbuff",this.usewheelbuff);
         addr90:
         return _loc1_;
      }
      
      private function _QMConsole_ToggleButton8_i() : ToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ToggleButton = new ToggleButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.toolTip = "Compare Bags?";
            if(_loc2_)
            {
               _loc1_.label = "bags";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "compareBags";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                        addr78:
                        BindingManager.executeBindings(this,"compareBags",this.compareBags);
                     }
                  }
               }
            }
            this.compareBags = _loc1_;
            if(_loc2_)
            {
               §§goto(addr78);
            }
         }
         return _loc1_;
      }
      
      private function _QMConsole_Button8_i() : Button
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Button = new Button();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.toolTip = "Will remove all Spin and Bonus Tokens!!";
            if(_loc3_)
            {
               _loc1_.label = "Spin Wheel";
               if(!_loc2_)
               {
                  _loc1_.id = "wheelSniffer";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                        §§goto(addr85);
                     }
                  }
               }
               §§goto(addr69);
            }
            _loc1_.document = this;
            if(_loc3_ || _loc3_)
            {
               addr69:
               this.wheelSniffer = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr85);
         }
         BindingManager.executeBindings(this,"wheelSniffer",this.wheelSniffer);
         addr85:
         return _loc1_;
      }
      
      private function _QMConsole_ProgressBar1_i() : ProgressBar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ProgressBar = new ProgressBar();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.label = "";
            if(!_loc3_)
            {
               _loc1_.mode = "manual";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.setStyle("labelWidth",0);
                  if(_loc2_)
                  {
                  }
                  addr99:
                  BindingManager.executeBindings(this,"progressBar",this.progressBar);
               }
               §§goto(addr105);
            }
            _loc1_.id = "progressBar";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr89);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr99);
            }
         }
         addr89:
         this.progressBar = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr99);
         }
         addr105:
         return _loc1_;
      }
      
      private function _QMConsole_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || _loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || Boolean(this))
            {
               addr168:
               §§push(§§newactivation());
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_)
                  {
                     §§push(0);
                     if(!_loc2_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():Boolean
                        {
                           return inventorySnapshot.selected;
                        },null,"divInventoryButton.enabled");
                        if(_loc3_ || _loc2_)
                        {
                        }
                        §§goto(addr193);
                     }
                     addr329:
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return wheelspins.text.length > 0;
                     },null,"wheelSniffer.enabled");
                     §§goto(addr273);
                  }
                  addr328:
                  §§goto(addr329);
                  §§push(9);
               }
               §§push(§§pop().§§slot[1]);
               if(_loc3_ || _loc3_)
               {
                  addr176:
                  §§push(4);
                  if(_loc3_)
                  {
                     addr179:
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return showFeatrueDebug.selected;
                     },null,"_QMConsole_VGroup3.includeInLayout");
                     if(_loc3_ || _loc1_)
                     {
                        addr193:
                        §§push(§§newactivation());
                        if(_loc3_ || _loc3_)
                        {
                           addr201:
                           §§push(§§pop().§§slot[1]);
                           if(_loc3_ || _loc1_)
                           {
                              §§push(5);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§pop()[§§pop()] = new Binding(this,function():Boolean
                                 {
                                    return showwheel.selected;
                                 },null,"_QMConsole_VGroup4.visible");
                                 if(_loc3_ || _loc2_)
                                 {
                                    §§goto(addr337);
                                 }
                                 §§goto(addr322);
                              }
                              addr301:
                              §§pop()[§§pop()] = new Binding(this,function():Boolean
                              {
                                 return wheelspins.text.length > 0;
                              },null,"compareBags.enabled");
                              if(!(_loc2_ && _loc1_))
                              {
                                 addr322:
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr337);
                              }
                              §§goto(addr336);
                           }
                           §§push(7);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§goto(addr273);
                           }
                           §§goto(addr301);
                        }
                        §§push(§§pop().§§slot[1]);
                        if(!_loc2_)
                        {
                           §§push(8);
                           if(!(_loc2_ && _loc1_))
                           {
                              §§goto(addr301);
                           }
                        }
                     }
                     §§goto(addr337);
                  }
                  §§goto(addr301);
               }
               §§goto(addr328);
            }
            §§push(§§newactivation());
            if(!(_loc2_ && _loc1_))
            {
               §§push(§§pop().§§slot[1]);
               if(_loc3_)
               {
                  §§push(1);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§pop()[§§pop()] = new Binding(this,function():Boolean
                     {
                        return showmacros.selected;
                     },null,"_QMConsole_VGroup2.visible");
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(§§newactivation());
                        if(_loc2_ && _loc1_)
                        {
                        }
                     }
                     §§goto(addr337);
                  }
                  §§goto(addr273);
               }
               §§goto(addr176);
            }
            §§push(§§pop().§§slot[1]);
            if(_loc3_)
            {
               §§push(2);
               if(_loc3_)
               {
                  §§pop()[§§pop()] = new Binding(this,function():Boolean
                  {
                     return showmacros.selected;
                  },null,"_QMConsole_VGroup2.includeInLayout");
                  if(_loc3_ || _loc1_)
                  {
                     §§push(§§newactivation());
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(§§pop().§§slot[1]);
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(3);
                           if(_loc3_)
                           {
                              §§pop()[§§pop()] = new Binding(this,function():Boolean
                              {
                                 return showFeatrueDebug.selected;
                              },null,"_QMConsole_VGroup3.visible");
                              if(_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§goto(addr168);
                                 }
                                 §§goto(addr201);
                              }
                              §§goto(addr193);
                           }
                           §§goto(addr179);
                        }
                        §§goto(addr176);
                     }
                     §§goto(addr257);
                  }
                  §§goto(addr254);
               }
               §§goto(addr301);
            }
            §§goto(addr337);
         }
         §§push(§§pop().§§slot[1]);
         if(!_loc2_)
         {
            §§goto(addr328);
         }
         addr337:
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§push(§§pop().§§slot[1]);
            if(!(_loc2_ && _loc2_))
            {
               §§push(6);
               if(_loc3_)
               {
                  §§pop()[§§pop()] = new Binding(this,function():Boolean
                  {
                     return showwheel.selected;
                  },null,"_QMConsole_VGroup4.includeInLayout");
                  if(!_loc2_)
                  {
                     addr254:
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        addr257:
                        §§push(§§pop().§§slot[1]);
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               addr273:
               §§pop()[§§pop()] = new Binding(this,function():Boolean
               {
                  return wheelspins.text.length > 0;
               },null,"usewheelbuff.enabled");
               if(!_loc2_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr336:
               §§push(§§newactivation());
            }
         }
         return §§pop().§§slot[1];
      }
      
      [Bindable(event="propertyChange")]
      public function get cleanBoulder() : Button
      {
         return this._1665131364cleanBoulder;
      }
      
      public function set cleanBoulder(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1665131364cleanBoulder;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1665131364cleanBoulder = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cleanBoulder",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get compareBags() : ToggleButton
      {
         return this._412894224compareBags;
      }
      
      public function set compareBags(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._412894224compareBags;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._412894224compareBags = param1;
                  if(_loc3_)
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"compareBags",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get console() : RichEditableText
      {
         return this._951510359console;
      }
      
      public function set console(param1:RichEditableText) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._951510359console;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._951510359console = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"console",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get constructAll() : Button
      {
         return this._1995998646constructAll;
      }
      
      public function set constructAll(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1995998646constructAll;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1995998646constructAll = param1;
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
            }
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"constructAll",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get divInventoryButton() : Button
      {
         return this._768939741divInventoryButton;
      }
      
      public function set divInventoryButton(param1:Button) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._768939741divInventoryButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._768939741divInventoryButton = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"divInventoryButton",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get divResourceButton() : ToggleButton
      {
         return this._390042577divResourceButton;
      }
      
      public function set divResourceButton(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._390042577divResourceButton;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr77);
         }
         this._390042577divResourceButton = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"divResourceButton",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get inagurateAll() : Button
      {
         return this._235254679inagurateAll;
      }
      
      public function set inagurateAll(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._235254679inagurateAll;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inagurateAll",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._235254679inagurateAll = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  §§goto(addr55);
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get inventorySnapshot() : ToggleButton
      {
         return this._64239424inventorySnapshot;
      }
      
      public function set inventorySnapshot(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._64239424inventorySnapshot;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._64239424inventorySnapshot = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inventorySnapshot",_loc2_,param1));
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
      public function get progressBar() : ProgressBar
      {
         return this._1131509414progressBar;
      }
      
      public function set progressBar(param1:ProgressBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1131509414progressBar;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1131509414progressBar = param1;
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"progressBar",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get repairAll() : Button
      {
         return this._762537260repairAll;
      }
      
      public function set repairAll(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._762537260repairAll;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._762537260repairAll = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"repairAll",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get showFeatrueDebug() : ToggleButton
      {
         return this._1529240512showFeatrueDebug;
      }
      
      public function set showFeatrueDebug(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1529240512showFeatrueDebug;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1529240512showFeatrueDebug = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"showFeatrueDebug",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get showmacros() : ToggleButton
      {
         return this._1509476196showmacros;
      }
      
      public function set showmacros(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1509476196showmacros;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1509476196showmacros = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"showmacros",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get showwheel() : ToggleButton
      {
         return this._1881524610showwheel;
      }
      
      public function set showwheel(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1881524610showwheel;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1881524610showwheel = param1;
                  if(_loc4_)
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"showwheel",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get traceFeatureStats() : ToggleButton
      {
         return this._809744082traceFeatureStats;
      }
      
      public function set traceFeatureStats(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._809744082traceFeatureStats;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._809744082traceFeatureStats = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"traceFeatureStats",_loc2_,param1));
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr42);
            }
         }
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get unlockAllExpansions() : Button
      {
         return this._1450144975unlockAllExpansions;
      }
      
      public function set unlockAllExpansions(param1:Button) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1450144975unlockAllExpansions;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1450144975unlockAllExpansions = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"unlockAllExpansions",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get usewheelbuff() : ToggleButton
      {
         return this._2021615751usewheelbuff;
      }
      
      public function set usewheelbuff(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2021615751usewheelbuff;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2021615751usewheelbuff = param1;
                  if(_loc3_ || Boolean(_loc2_))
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"usewheelbuff",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get wheelSniffer() : Button
      {
         return this._1413042176wheelSniffer;
      }
      
      public function set wheelSniffer(param1:Button) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1413042176wheelSniffer;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._1413042176wheelSniffer = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"wheelSniffer",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get wheelspins() : TextInput
      {
         return this._1668363766wheelspins;
      }
      
      public function set wheelspins(param1:TextInput) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1668363766wheelspins;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr72);
         }
         this._1668363766wheelspins = param1;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"wheelspins",_loc2_,param1));
         addr72:
      }
   }
}

