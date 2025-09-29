package net.bigpoint.cityrama.view.shopBook.ui.components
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
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.TextInputCursorSave;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.events.TextOperationEvent;
   import spark.filters.GlowFilter;
   
   use namespace mx_internal;
   
   public class NumericMaxStepperComponent extends Group implements IBindingClient
   {
      public static const KEY_RETURN:String = "KEY_RETURN";
      
      public static const MAX_MINUS_CLICKED:String = "MAX_MINUS_CLICKED";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         KEY_RETURN = "KEY_RETURN";
         if(_loc1_)
         {
            MAX_MINUS_CLICKED = "MAX_MINUS_CLICKED";
            if(_loc1_ || _loc2_)
            {
            }
         }
         §§goto(addr40);
      }
      
      public static const MAX_PLUS_CLICKED:String = "MAX_PLUS_CLICKED";
      
      addr40:
      
      private var _1775187398bgMiddle:BriskImageDynaLib;
      
      private var _391156076maxMinus:MultistateButton;
      
      private var _843994398maxPlus:MultistateButton;
      
      private var _103901296minus:MultistateButton;
      
      private var _3444122plus:MultistateButton;
      
      private var _2025208835valueLabel:TextInputCursorSave;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _value:uint = 1;
      
      private var _intervalID:uint;
      
      private var _timeoutID:uint;
      
      private var _step:int;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function NumericMaxStepperComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_ || _loc2_)
         {
            §§push(null);
            if(!(_loc4_ && _loc3_))
            {
               §§pop().§§slot[3] = §§pop();
               addr102:
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                  }
               }
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§pop().§§slot[2] = [];
                  if(_loc3_ || _loc1_)
                  {
                     addr115:
                     §§push(§§newactivation());
                     if(_loc4_ && _loc1_)
                     {
                     }
                  }
                  addr160:
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§pop().§§slot[5]["init"](null);
                     if(_loc3_)
                     {
                        addr175:
                        _watcherSetupUtil.setup(this,function(param1:String):*
                        {
                           return target[param1];
                        },function(param1:String):*
                        {
                           return NumericMaxStepperComponent[param1];
                        },bindings,watchers);
                        addr255:
                        if(!_loc4_)
                        {
                           mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                           if(_loc3_ || _loc3_)
                           {
                              mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                              if(_loc4_)
                              {
                              }
                           }
                           addr251:
                           §§push(§§newactivation());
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
                                    if(_loc4_ && _loc3_)
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc3_ || _loc1_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc3_ || Boolean(this))
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(!_loc3_)
                                          {
                                             continue loop2;
                                          }
                                       }
                                       §§push(§§newactivation());
                                       if(_loc3_ || _loc3_)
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
                                    continue loop1;
                                 }
                                 return;
                              }
                           }
                        }
                     }
                     addr225:
                     this.mxmlContent = [this._NumericMaxStepperComponent_HGroup1_c(),this._NumericMaxStepperComponent_TextInputCursorSave1_i()];
                     if(_loc3_ || Boolean(this))
                     {
                        this.addEventListener("creationComplete",this.___NumericMaxStepperComponent_Group1_creationComplete);
                        if(!(_loc4_ && _loc1_))
                        {
                           §§goto(addr251);
                        }
                     }
                     §§goto(addr255);
                  }
               }
               §§pop().§§slot[3] = this;
               if(!_loc4_)
               {
                  addr128:
                  if(_watcherSetupUtil == null)
                  {
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_shopBook_ui_components_NumericMaxStepperComponentWatcherSetupUtil");
                           if(_loc4_ && _loc1_)
                           {
                           }
                           §§goto(addr251);
                        }
                     }
                     §§goto(addr160);
                  }
               }
               §§goto(addr175);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && _loc2_))
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr128);
                  }
                  §§goto(addr115);
               }
               super();
               if(_loc3_)
               {
                  mx_internal::_document = this;
                  if(_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!(_loc4_ && _loc3_))
                     {
                        §§pop().§§slot[1] = this._NumericMaxStepperComponent_bindingsSetup();
                        if(_loc3_ || _loc1_)
                        {
                        }
                        §§goto(addr225);
                     }
                  }
                  §§goto(addr102);
               }
               §§goto(addr128);
            }
            §§goto(addr251);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr175);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            NumericMaxStepperComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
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
      
      private function handleCreationComplete(param1:*) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.value = 1;
            if(_loc2_ || _loc2_)
            {
               §§push(this.minus);
               if(!(_loc3_ && param1))
               {
                  §§pop().addEventListener(MouseEvent.CLICK,this.handleMinusClick);
                  if(!_loc3_)
                  {
                     addr84:
                     §§push(this.plus);
                     if(_loc2_ || _loc3_)
                     {
                        §§pop().addEventListener(MouseEvent.CLICK,this.handlePlusClick);
                        if(!_loc3_)
                        {
                           addr130:
                           §§push(this.valueLabel);
                           if(!_loc3_)
                           {
                              §§pop().setStyle("backgroundAlpha",0);
                              if(_loc2_)
                              {
                              }
                              addr128:
                              §§push(this.valueLabel);
                           }
                           §§pop().addEventListener(KeyboardEvent.KEY_UP,this.onInputKeyUp);
                        }
                        §§push(this.minus);
                     }
                     §§pop().addEventListener(MouseEvent.MOUSE_DOWN,this.handlePlusDown);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        addr96:
                        §§push(this.valueLabel);
                        if(!(_loc3_ && _loc3_))
                        {
                           §§pop().filters = [new GlowFilter(0,1,2,2,10)];
                           if(!(_loc3_ && _loc3_))
                           {
                              §§goto(addr128);
                           }
                        }
                        §§goto(addr130);
                     }
                  }
               }
               §§pop().addEventListener(MouseEvent.MOUSE_DOWN,this.handleMinusDown);
               if(_loc2_)
               {
                  §§goto(addr84);
                  §§push(this.plus);
               }
               §§goto(addr96);
            }
         }
      }
      
      private function onInputKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(param1.keyCode == Keyboard.ENTER)
            {
               if(!_loc2_)
               {
                  §§push(this.valueLabel);
                  if(!_loc2_)
                  {
                     §§push(§§pop().text == "");
                     if(!_loc2_)
                     {
                        §§push(!§§pop());
                        if(_loc3_)
                        {
                        }
                        addr79:
                        if(!§§pop())
                        {
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                           §§pop();
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(this.valueLabel);
                           }
                        }
                     }
                     §§goto(addr79);
                  }
                  §§push(§§pop().text == "0");
                  if(_loc2_)
                  {
                  }
                  §§goto(addr79);
               }
               dispatchEvent(new Event(KEY_RETURN));
            }
         }
      }
      
      private function handlePlusDown(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.root.addEventListener(MouseEvent.MOUSE_UP,this.handleMouseUp);
            if(!(_loc2_ && _loc3_))
            {
               clearInterval(this._intervalID);
               if(_loc3_ || _loc2_)
               {
                  clearTimeout(this._timeoutID);
                  if(_loc2_)
                  {
                  }
                  §§goto(addr71);
               }
            }
         }
         this._step = 1;
         if(_loc3_)
         {
            §§goto(addr71);
         }
         addr71:
         this._timeoutID = setTimeout(this.beginInterval,500);
      }
      
      private function beginInterval() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            clearInterval(this._intervalID);
            if(_loc2_ && _loc1_)
            {
            }
            §§goto(addr40);
         }
         this._intervalID = setInterval(this.doInterval,10);
         addr40:
      }
      
      private function handleMouseUp(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this.root.removeEventListener(MouseEvent.MOUSE_UP,this.handleMouseUp);
            if(_loc2_ && Boolean(param1))
            {
            }
            §§goto(addr60);
         }
         clearInterval(this._intervalID);
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr60);
         }
         addr60:
         clearTimeout(this._timeoutID);
      }
      
      private function handleMinusDown(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this.root.addEventListener(MouseEvent.MOUSE_UP,this.handleMouseUp);
            if(!(_loc3_ && _loc2_))
            {
               clearInterval(this._intervalID);
               if(_loc3_)
               {
               }
               §§goto(addr65);
            }
            clearTimeout(this._timeoutID);
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr65);
         }
         this._timeoutID = setTimeout(this.beginInterval,500);
         addr65:
         this._step = -1;
         if(_loc3_ && _loc3_)
         {
         }
      }
      
      private function doInterval() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            this.value += this._step;
         }
      }
      
      private function handleMinusClick(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!(_loc5_ && Boolean(param1)))
         {
            var _loc2_:* = this;
            var _loc3_:* = _loc2_.value - 1;
            if(_loc4_ || Boolean(_loc2_))
            {
               _loc2_.value = _loc3_;
            }
         }
      }
      
      private function handlePlusClick(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            var _loc2_:* = this;
            var _loc3_:* = _loc2_.value + 1;
            if(_loc5_)
            {
               _loc2_.value = _loc3_;
            }
         }
      }
      
      private function handleMaxPlusClick() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            dispatchEvent(new Event(MAX_PLUS_CLICKED,true,true));
            if(_loc1_)
            {
            }
            §§goto(addr27);
         }
         this.enableMaxPlusButton(false);
         addr27:
      }
      
      private function handleMaxMinusClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            dispatchEvent(new Event(MAX_MINUS_CLICKED,true,true));
            if(_loc1_ && _loc1_)
            {
            }
            §§goto(addr40);
         }
         this.enableMaxMinusButton(false);
         addr40:
      }
      
      public function get value() : uint
      {
         return this._value;
      }
      
      public function set value(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._value = param1;
            if(!_loc2_)
            {
               this.valueLabel.text = param1.toString();
               if(_loc2_)
               {
               }
            }
            §§goto(addr96);
         }
         if(param1 <= 1)
         {
            if(_loc3_)
            {
               §§push(this.minus);
               if(_loc3_)
               {
                  §§push(false);
                  if(!(_loc2_ && _loc3_))
                  {
                     §§pop().enabled = §§pop();
                     if(_loc3_ || Boolean(param1))
                     {
                        clearInterval(this._intervalID);
                        if(_loc3_ || _loc2_)
                        {
                           clearTimeout(this._timeoutID);
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr96);
                     }
                  }
               }
               addr93:
               §§pop().enabled = §§pop();
               if(!_loc2_)
               {
                  §§goto(addr96);
               }
            }
            addr96:
            dispatchEvent(new Event(Event.CHANGE,true,true));
            return;
         }
         §§push(this.minus);
         §§goto(addr93);
         §§push(true);
      }
      
      public function enableMaxMinusButton(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.maxMinus.enabled = param1;
         }
      }
      
      public function enableMaxPlusButton(param1:Boolean = true) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.maxPlus.enabled = param1;
         }
      }
      
      private function _NumericMaxStepperComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                  }
                  _loc1_.mxmlContent = [this._NumericMaxStepperComponent_MultistateButton1_i(),this._NumericMaxStepperComponent_MultistateButton2_i(),this._NumericMaxStepperComponent_HGroup2_c(),this._NumericMaxStepperComponent_MultistateButton3_i(),this._NumericMaxStepperComponent_MultistateButton4_i()];
                  addr57:
                  if(_loc3_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.gap = 2;
               if(_loc3_)
               {
                  §§goto(addr57);
               }
            }
            §§goto(addr97);
         }
         _loc1_.document = this;
         addr97:
         return _loc1_;
      }
      
      private function _NumericMaxStepperComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc3_)
         {
            _loc1_.width = 40;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.libNameLeft = "gui_popups_shopBook";
               if(_loc3_ && _loc3_)
               {
               }
               addr78:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     addr95:
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr110);
                  }
               }
            }
            this.maxMinus = _loc1_;
            if(_loc2_)
            {
               §§goto(addr110);
            }
            addr110:
            BindingManager.executeBindings(this,"maxMinus",this.maxMinus);
            return _loc1_;
         }
         _loc1_.imageNameLeft = "button_icon_minus_double";
         if(_loc2_ || _loc2_)
         {
            _loc1_.addEventListener("click",this.__maxMinus_click);
            if(_loc2_ || Boolean(this))
            {
               _loc1_.id = "maxMinus";
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr78);
               }
            }
         }
         §§goto(addr95);
      }
      
      public function __maxMinus_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleMaxMinusClick();
         }
      }
      
      private function _NumericMaxStepperComponent_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.width = 27;
            if(_loc2_)
            {
               _loc1_.libNameLeft = "gui_popups_shopBook";
               if(!_loc3_)
               {
                  _loc1_.imageNameLeft = "button_icon_minus_mini";
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.useMiniSkin = true;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "minus";
                        if(_loc3_ && _loc2_)
                        {
                        }
                        addr88:
                        this.minus = _loc1_;
                        if(_loc2_ || Boolean(_loc1_))
                        {
                        }
                     }
                     §§goto(addr104);
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  §§goto(addr88);
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr88);
         }
         addr98:
         BindingManager.executeBindings(this,"minus",this.minus);
         addr104:
         return _loc1_;
      }
      
      private function _NumericMaxStepperComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.verticalCenter = 0;
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr84);
         }
         _loc1_.mxmlContent = [this._NumericMaxStepperComponent_BriskImageDynaLib1_c(),this._NumericMaxStepperComponent_BriskImageDynaLib2_i(),this._NumericMaxStepperComponent_BriskImageDynaLib3_c()];
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr84);
               }
            }
         }
         addr84:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _NumericMaxStepperComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "bar_grey_left";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _NumericMaxStepperComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "bar_grey_middle";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               _loc1_.id = "bgMiddle";
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr109);
                  }
                  §§goto(addr93);
               }
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
                  addr93:
                  this.bgMiddle = _loc1_;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr109);
            }
         }
         BindingManager.executeBindings(this,"bgMiddle",this.bgMiddle);
         addr109:
         return _loc1_;
      }
      
      private function _NumericMaxStepperComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_shopBook";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "bar_grey_right";
               if(_loc3_)
               {
               }
               addr58:
               _loc1_.document = this;
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr58);
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _NumericMaxStepperComponent_MultistateButton3_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.width = 27;
            if(!_loc3_)
            {
               _loc1_.libNameLeft = "gui_popups_shopBook";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.imageNameLeft = "button_icon_plus_mini";
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.useMiniSkin = true;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr83:
                  _loc1_.document = this;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr98:
                  BindingManager.executeBindings(this,"plus",this.plus);
               }
               §§goto(addr104);
            }
            §§goto(addr93);
         }
         _loc1_.id = "plus";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr83);
               }
            }
            addr93:
            this.plus = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr98);
            }
            addr104:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _NumericMaxStepperComponent_MultistateButton4_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!_loc2_)
         {
            _loc1_.width = 40;
            if(_loc3_ || _loc2_)
            {
               _loc1_.libNameLeft = "gui_popups_shopBook";
               if(!_loc2_)
               {
                  _loc1_.imageNameLeft = "button_icon_plus_double";
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.addEventListener("click",this.__maxPlus_click);
                     if(!_loc2_)
                     {
                        _loc1_.id = "maxPlus";
                        if(_loc3_)
                        {
                        }
                     }
                     addr76:
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                        addr81:
                        this.maxPlus = _loc1_;
                        if(!_loc2_)
                        {
                           BindingManager.executeBindings(this,"maxPlus",this.maxPlus);
                        }
                     }
                  }
               }
               return _loc1_;
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr76);
            }
         }
         §§goto(addr81);
      }
      
      public function __maxPlus_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.handleMaxPlusClick();
         }
      }
      
      private function _NumericMaxStepperComponent_TextInputCursorSave1_i() : TextInputCursorSave
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TextInputCursorSave = new TextInputCursorSave();
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 1;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.text = "1";
                  if(_loc3_)
                  {
                  }
                  addr72:
                  _loc1_.styleName = "bigNumStepper";
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr82:
                     _loc1_.addEventListener("change",this.__valueLabel_change);
                     if(!_loc2_)
                     {
                        addr89:
                        _loc1_.id = "valueLabel";
                        if(_loc3_)
                        {
                        }
                     }
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     this.valueLabel = _loc1_;
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
               }
               BindingManager.executeBindings(this,"valueLabel",this.valueLabel);
            }
            _loc1_.restrict = " 0123456789";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.selectable = true;
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr72);
               }
               §§goto(addr89);
            }
            §§goto(addr82);
         }
         return _loc1_;
      }
      
      public function __valueLabel_change(param1:TextOperationEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.value = Number(this.valueLabel.text);
         }
      }
      
      public function ___NumericMaxStepperComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _NumericMaxStepperComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc2_ && Boolean(this)))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(0);
                     if(_loc3_)
                     {
                        §§pop()[§§pop()] = new Binding(this,function():String
                        {
                           var _loc1_:* = getStyle("tooltipMaxMinus");
                           return _loc1_ == undefined ? null : String(_loc1_);
                        },null,"maxMinus.toolTip");
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                           }
                           §§goto(addr104);
                        }
                        addr96:
                        §§push(§§newactivation());
                        if(!(_loc2_ && _loc3_))
                        {
                           §§goto(addr104);
                        }
                     }
                     addr108:
                     §§pop()[§§pop()] = new Binding(this,function():Number
                     {
                        return bgMiddle.width;
                     },null,"valueLabel.width");
                  }
                  addr77:
                  §§push(1);
                  if(!_loc2_)
                  {
                     §§pop()[§§pop()] = new Binding(this,function():String
                     {
                        var _loc1_:* = getStyle("tooltipMaxPlus");
                        return _loc1_ == undefined ? null : String(_loc1_);
                     },null,"maxPlus.toolTip");
                     if(_loc3_)
                     {
                        §§goto(addr96);
                     }
                  }
                  §§goto(addr108);
               }
               §§push(§§pop().§§slot[1]);
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr77);
               }
               §§goto(addr104);
            }
            §§push(§§newactivation());
         }
         addr104:
         §§push(§§pop().§§slot[1]);
         if(!_loc2_)
         {
            §§push(2);
         }
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get bgMiddle() : BriskImageDynaLib
      {
         return this._1775187398bgMiddle;
      }
      
      public function set bgMiddle(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1775187398bgMiddle;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1775187398bgMiddle = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bgMiddle",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get maxMinus() : MultistateButton
      {
         return this._391156076maxMinus;
      }
      
      public function set maxMinus(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._391156076maxMinus;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._391156076maxMinus = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"maxMinus",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get maxPlus() : MultistateButton
      {
         return this._843994398maxPlus;
      }
      
      public function set maxPlus(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._843994398maxPlus;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._843994398maxPlus = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"maxPlus",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get minus() : MultistateButton
      {
         return this._103901296minus;
      }
      
      public function set minus(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._103901296minus;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._103901296minus = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"minus",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get plus() : MultistateButton
      {
         return this._3444122plus;
      }
      
      public function set plus(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._3444122plus;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._3444122plus = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plus",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get valueLabel() : TextInputCursorSave
      {
         return this._2025208835valueLabel;
      }
      
      public function set valueLabel(param1:TextInputCursorSave) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2025208835valueLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._2025208835valueLabel = param1;
                  if(!(_loc4_ && Boolean(this)))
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"valueLabel",_loc2_,param1));
         addr72:
      }
   }
}

