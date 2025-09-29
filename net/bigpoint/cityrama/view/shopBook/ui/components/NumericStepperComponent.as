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
   
   public class NumericStepperComponent extends Group implements IBindingClient
   {
      public static const KEY_RETURN:String = "KEY_RETURN";
      
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         KEY_RETURN = "KEY_RETURN";
      }
      
      private var _1691997336inputBackground:BriskImageDynaLib;
      
      private var _103901296minus:MultistateButton;
      
      private var _3444122plus:MultistateButton;
      
      private var _2025208835valueLabel:TextInputCursorSave;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _value:uint = 1;
      
      private var _intervalID:uint;
      
      private var _timeoutID:uint;
      
      private var _step:int;
      
      private var _ctrlPressed:Boolean;
      
      private var _max:uint;
      
      private var _min:uint;
      
      private var _limit:uint;
      
      private var _minMaxSet:Boolean;
      
      private var _limitSet:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function NumericStepperComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               if(!_loc4_)
               {
                  addr158:
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(!(_loc4_ && _loc1_))
                  {
                     addr175:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return NumericStepperComponent[param1];
                     },bindings,watchers);
                     if(_loc3_ || _loc3_)
                     {
                        addr191:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc3_)
                        {
                        }
                     }
                     addr230:
                     this.mxmlContent = [this._NumericStepperComponent_HGroup1_c(),this._NumericStepperComponent_TextInputCursorSave1_i()];
                     if(!_loc4_)
                     {
                        addr239:
                        this.addEventListener("creationComplete",this.___NumericStepperComponent_Group1_creationComplete);
                        if(_loc4_ && _loc2_)
                        {
                        }
                        addr255:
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
                                    if(_loc4_)
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(_loc3_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(_loc3_)
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(!_loc4_)
                                          {
                                             §§push(§§newactivation());
                                             if(_loc3_ || Boolean(this))
                                             {
                                                §§pop().§§slot[4] = §§pop();
                                                if(!_loc3_)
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
                  }
                  mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                  if(!(_loc4_ && _loc1_))
                  {
                     §§goto(addr230);
                  }
                  §§goto(addr255);
               }
               addr251:
               §§push(§§newactivation());
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_ || _loc1_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc4_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_ || _loc3_)
                     {
                     }
                     §§goto(addr191);
                  }
                  addr110:
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     addr113:
                     §§pop().§§slot[3] = this;
                     if(!(_loc4_ && _loc2_))
                     {
                        if(_watcherSetupUtil == null)
                        {
                           if(_loc3_ || _loc3_)
                           {
                              §§push(§§newactivation());
                              if(_loc4_)
                              {
                              }
                           }
                        }
                     }
                     §§goto(addr175);
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_shopBook_ui_components_NumericStepperComponentWatcherSetupUtil");
                  if(!_loc4_)
                  {
                     §§push(§§newactivation());
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr158);
                     }
                  }
                  §§goto(addr251);
               }
               §§goto(addr158);
            }
            this.mx_internal::_bindingsBeginWithWord = {};
            if(_loc3_)
            {
               super();
               if(!(_loc4_ && _loc3_))
               {
                  mx_internal::_document = this;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr239);
            }
            §§push(§§newactivation());
            if(!_loc4_)
            {
               §§pop().§§slot[1] = this._NumericStepperComponent_bindingsSetup();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§pop().§§slot[2] = [];
                     if(_loc3_)
                     {
                     }
                     §§goto(addr239);
                  }
               }
               §§goto(addr110);
            }
            §§goto(addr113);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr239);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            NumericStepperComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr48);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr48:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.value = 1;
            if(_loc2_ && _loc2_)
            {
            }
            addr58:
            if(stage)
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  stage.addEventListener(KeyboardEvent.KEY_DOWN,this.handleKeyDown);
                  if(_loc3_)
                  {
                  }
                  addr120:
                  this.plus.addEventListener(MouseEvent.MOUSE_DOWN,this.handlePlusDown);
                  addr118:
                  if(_loc3_)
                  {
                     addr127:
                     §§push(this.valueLabel);
                     if(_loc3_ || Boolean(this))
                     {
                        addr143:
                        §§pop().filters = [new GlowFilter(0,1,2,2,10)];
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        §§goto(addr166);
                     }
                     §§goto(addr161);
                  }
                  addr161:
                  §§pop().addEventListener(KeyboardEvent.KEY_UP,this.onInputKeyUp);
                  addr166:
                  return;
                  §§push(this.valueLabel);
               }
               stage.addEventListener(KeyboardEvent.KEY_UP,this.handleKeyUp);
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr118);
            }
            §§push(this.valueLabel);
            if(_loc3_ || Boolean(param1))
            {
               §§pop().setStyle("backgroundAlpha",0);
               if(_loc3_)
               {
                  addr111:
                  this.minus.addEventListener(MouseEvent.MOUSE_DOWN,this.handleMinusDown);
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr118);
            }
            §§goto(addr143);
         }
         §§push(this.minus);
         if(!(_loc2_ && Boolean(this)))
         {
            §§pop().addEventListener(MouseEvent.CLICK,this.handleMinusClick);
            if(_loc3_)
            {
               §§push(this.plus);
               if(_loc3_)
               {
                  §§pop().addEventListener(MouseEvent.CLICK,this.handlePlusClick);
                  if(!_loc2_)
                  {
                     §§goto(addr58);
                  }
               }
               §§goto(addr120);
            }
            §§goto(addr127);
         }
         §§goto(addr111);
      }
      
      private function onInputKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1.keyCode == Keyboard.ENTER)
            {
               if(_loc2_ || _loc2_)
               {
                  §§push(this.valueLabel);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(§§pop().text == "");
                     if(_loc2_ || Boolean(param1))
                     {
                        §§push(!§§pop());
                        if(_loc3_)
                        {
                        }
                        addr82:
                        if(!§§pop())
                        {
                           if(!(_loc3_ && _loc2_))
                           {
                              dispatchEvent(new Event(KEY_RETURN));
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                     }
                     §§goto(addr82);
                  }
                  addr77:
                  §§push(§§pop().text == "0");
                  if(_loc3_)
                  {
                  }
                  §§goto(addr82);
               }
               §§goto(addr77);
               §§push(this.valueLabel);
            }
         }
      }
      
      private function handleKeyUp(param1:KeyboardEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            if(param1.keyCode == Keyboard.CONTROL)
            {
               if(_loc2_)
               {
                  this._ctrlPressed = false;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr82);
               }
            }
            §§goto(addr70);
         }
         §§push(this._minMaxSet);
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr69);
         }
         addr70:
         §§push(this.value > this._max);
         if(!_loc3_)
         {
            if(§§pop())
            {
               if(!_loc3_)
               {
                  §§pop();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr82);
               }
               addr69:
               §§push(§§pop());
            }
         }
         if(§§pop())
         {
            if(_loc2_ || Boolean(this))
            {
               this.value = this._max;
            }
         }
         addr82:
      }
      
      private function handleKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1.keyCode == Keyboard.CONTROL)
            {
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr30);
         }
         this._ctrlPressed = true;
         addr30:
      }
      
      private function handlePlusDown(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this.root.addEventListener(MouseEvent.MOUSE_UP,this.handleMouseUp);
            if(_loc3_ || _loc3_)
            {
               clearInterval(this._intervalID);
               if(!_loc2_)
               {
                  clearTimeout(this._timeoutID);
                  if(!_loc2_)
                  {
                     this._step = 1;
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr73);
            }
         }
         this._timeoutID = setTimeout(this.beginInterval,500);
         addr73:
      }
      
      private function beginInterval() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            clearInterval(this._intervalID);
            if(_loc2_)
            {
               this._intervalID = setInterval(this.doInterval,10);
            }
         }
      }
      
      private function handleMouseUp(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.root.removeEventListener(MouseEvent.MOUSE_UP,this.handleMouseUp);
            if(_loc2_ || Boolean(param1))
            {
            }
            §§goto(addr47);
         }
         clearInterval(this._intervalID);
         if(!_loc3_)
         {
            §§goto(addr47);
         }
         addr47:
         clearTimeout(this._timeoutID);
      }
      
      private function handleMinusDown(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.root.addEventListener(MouseEvent.MOUSE_UP,this.handleMouseUp);
            if(!_loc3_)
            {
               clearInterval(this._intervalID);
               if(_loc2_)
               {
               }
               addr50:
               this._step = -1;
               if(_loc2_)
               {
                  this._timeoutID = setTimeout(this.beginInterval,500);
               }
            }
            clearTimeout(this._timeoutID);
            if(_loc2_)
            {
               §§goto(addr50);
            }
         }
      }
      
      private function doInterval() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(this._limitSet)
            {
               if(_loc1_ && _loc2_)
               {
               }
               addr71:
            }
            else
            {
               this.value += this._step;
            }
            §§goto(addr79);
         }
         if(this.value + this._step >= this._limit)
         {
            if(_loc2_)
            {
               this.value = this._limit;
               if(_loc1_ && Boolean(this))
               {
               }
            }
            §§goto(addr71);
         }
         else
         {
            this.value += this._step;
            if(!_loc1_)
            {
               §§goto(addr71);
            }
         }
         addr79:
      }
      
      private function handleMinusClick(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            §§push(this._ctrlPressed);
            if(!(_loc5_ && _loc3_))
            {
               §§push(§§pop());
               if(_loc5_ && _loc3_)
               {
               }
               §§goto(addr50);
            }
            if(§§pop())
            {
               if(_loc4_)
               {
                  §§pop();
                  if(_loc4_)
                  {
                  }
                  §§goto(addr67);
               }
               addr50:
               §§goto(addr58);
            }
            addr58:
            if(§§pop())
            {
               if(!_loc5_)
               {
                  this.value = this._min;
                  if(_loc4_)
                  {
                     addr67:
                  }
               }
            }
            else
            {
               var _loc2_:* = this;
               var _loc3_:* = _loc2_.value - 1;
               if(_loc4_)
               {
                  _loc2_.value = _loc3_;
               }
            }
            return;
         }
         §§push(this._minMaxSet);
         if(_loc4_)
         {
         }
         §§goto(addr50);
      }
      
      private function handlePlusClick(param1:MouseEvent) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(this))
         {
            §§push(this._ctrlPressed);
            if(_loc4_)
            {
               §§push(§§pop());
               if(!_loc5_)
               {
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                        §§pop();
                        if(_loc4_ || Boolean(param1))
                        {
                           §§push(this._minMaxSet);
                           if(!_loc5_)
                           {
                              §§push(§§pop());
                              if(_loc4_ || _loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                        this.value = this._max;
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                     addr78:
                     if(this.value + 1 > this._limit)
                     {
                        if(!(_loc5_ && _loc2_))
                        {
                           this.value = this._limit;
                           if(!(_loc5_ && _loc2_))
                           {
                              addr103:
                           }
                        }
                        addr131:
                     }
                     else
                     {
                        var _loc2_:* = this;
                        var _loc3_:* = _loc2_.value + 1;
                        if(_loc4_)
                        {
                           _loc2_.value = _loc3_;
                        }
                        if(!(_loc5_ && Boolean(_loc3_)))
                        {
                           §§goto(addr131);
                        }
                     }
                  }
                  else
                  {
                     §§push(this._limitSet);
                  }
               }
            }
            if(§§pop())
            {
               if(!_loc5_)
               {
                  §§goto(addr78);
               }
               §§goto(addr103);
            }
            else
            {
               _loc2_ = this;
               _loc3_ = _loc2_.value + 1;
               if(_loc4_)
               {
                  _loc2_.value = _loc3_;
               }
            }
         }
      }
      
      public function get value() : uint
      {
         return this._value;
      }
      
      public function set value(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._value = param1;
            if(!_loc3_)
            {
               this.valueLabel.text = param1.toString();
               if(!_loc3_)
               {
                  if(param1 <= 1)
                  {
                     if(_loc2_ || Boolean(param1))
                     {
                     }
                     addr64:
                     clearInterval(this._intervalID);
                     if(_loc2_ || _loc3_)
                     {
                        clearTimeout(this._timeoutID);
                        if(!(_loc3_ && Boolean(this)))
                        {
                           addr86:
                        }
                        addr105:
                        this.plus.enabled = param1 < this._limit;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr122);
                     }
                     §§goto(addr114);
                  }
                  else
                  {
                     §§push(this.minus);
                  }
                  addr90:
                  §§pop().enabled = true;
                  addr89:
                  if(_loc3_)
                  {
                  }
                  §§goto(addr114);
               }
            }
            if(this._limitSet)
            {
               if(!_loc3_)
               {
                  §§goto(addr105);
               }
            }
            addr114:
            dispatchEvent(new Event(Event.CHANGE,true,true));
            addr122:
            return;
         }
         §§push(this.minus);
         if(_loc2_ || _loc3_)
         {
            §§push(false);
            if(!(_loc3_ && _loc2_))
            {
               §§pop().enabled = §§pop();
               if(!_loc3_)
               {
                  §§goto(addr64);
               }
               §§goto(addr86);
            }
            §§goto(addr64);
         }
         else
         {
            §§goto(addr89);
         }
      }
      
      public function setMaxMin(param1:uint, param2:uint) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            this._max = param1;
            if(!(_loc4_ && Boolean(param1)))
            {
               this._min = param2;
               if(_loc3_ || Boolean(this))
               {
                  if(param2 == 0)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  addr69:
                  this._minMaxSet = true;
               }
            }
            this._min = 1;
            if(!_loc4_)
            {
               §§goto(addr69);
            }
         }
      }
      
      public function setLimit(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._limit = param1;
            if(_loc3_ || Boolean(this))
            {
               this._limitSet = true;
            }
         }
      }
      
      private function _NumericStepperComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr75);
            }
            _loc1_.gap = 15;
            if(_loc2_)
            {
            }
            §§goto(addr75);
         }
         _loc1_.mxmlContent = [this._NumericStepperComponent_MultistateButton1_i(),this._NumericStepperComponent_HGroup2_c(),this._NumericStepperComponent_MultistateButton2_i()];
         if(!(_loc2_ && _loc3_))
         {
            addr75:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  addr85:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr85);
      }
      
      private function _NumericStepperComponent_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 40;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.libNameLeft = "gui_popups_shopBook";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.imageNameLeft = "button_icon_minus";
                  if(_loc3_)
                  {
                  }
                  addr84:
                  this.minus = _loc1_;
                  if(!_loc2_)
                  {
                     addr89:
                     BindingManager.executeBindings(this,"minus",this.minus);
                  }
                  §§goto(addr95);
               }
               addr62:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  addr95:
                  return _loc1_;
               }
               §§goto(addr84);
            }
            _loc1_.id = "minus";
            if(_loc3_)
            {
               §§goto(addr62);
            }
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr84);
         }
         §§goto(addr89);
      }
      
      private function _NumericStepperComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.verticalCenter = 0;
               if(_loc3_)
               {
               }
               §§goto(addr67);
            }
         }
         _loc1_.left = 10;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.right = 10;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr67);
            }
            addr67:
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._NumericStepperComponent_BriskImageDynaLib1_c(),this._NumericStepperComponent_BriskImageDynaLib2_i(),this._NumericStepperComponent_BriskImageDynaLib3_c()];
               if(_loc3_)
               {
               }
               §§goto(addr103);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr103);
         }
         addr103:
         return _loc1_;
      }
      
      private function _NumericStepperComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(_loc3_)
            {
            }
            addr58:
            _loc1_.document = this;
            §§goto(addr61);
         }
         _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcebase_left";
         if(_loc2_ || Boolean(this))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            addr61:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _NumericStepperComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcebase_middle";
               if(_loc2_)
               {
               }
               addr74:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr89);
               }
               §§goto(addr84);
            }
            §§goto(addr79);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "inputBackground";
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr74);
               }
               addr79:
               _loc1_.document = this;
               if(_loc3_)
               {
                  addr84:
                  this.inputBackground = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr89);
            }
         }
         addr89:
         BindingManager.executeBindings(this,"inputBackground",this.inputBackground);
         return _loc1_;
      }
      
      private function _NumericStepperComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_mainmenue";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "ui_main_inner_ressourcebase_right";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _NumericStepperComponent_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 40;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.libNameLeft = "gui_popups_shopBook";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.imageNameLeft = "button_icon_positive";
                  if(_loc2_)
                  {
                     _loc1_.id = "plus";
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ && _loc2_)
                           {
                           }
                           §§goto(addr94);
                        }
                     }
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr88);
                  }
               }
            }
         }
         this.plus = _loc1_;
         if(!_loc3_)
         {
            addr88:
            BindingManager.executeBindings(this,"plus",this.plus);
            §§goto(addr94);
         }
         addr94:
         return _loc1_;
      }
      
      private function _NumericStepperComponent_TextInputCursorSave1_i() : TextInputCursorSave
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TextInputCursorSave = new TextInputCursorSave();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_ && _loc3_)
            {
            }
            addr67:
            _loc1_.selectable = true;
            if(!_loc2_)
            {
               addr72:
               _loc1_.styleName = "numStepper";
               if(_loc2_)
               {
               }
               §§goto(addr106);
            }
            _loc1_.addEventListener("change",this.__valueLabel_change);
            if(!(_loc2_ && Boolean(this)))
            {
               addr89:
               _loc1_.id = "valueLabel";
               if(_loc3_)
               {
               }
               §§goto(addr121);
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr106);
               }
               addr106:
               _loc1_.document = this;
               if(!_loc2_)
               {
                  addr111:
                  this.valueLabel = _loc1_;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr121:
                     BindingManager.executeBindings(this,"valueLabel",this.valueLabel);
                  }
               }
               return _loc1_;
            }
            §§goto(addr111);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ || _loc2_)
         {
            _loc1_.text = "1";
            if(_loc3_)
            {
               _loc1_.restrict = " 0123456789";
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr67);
            }
            §§goto(addr72);
         }
         §§goto(addr89);
      }
      
      public function __valueLabel_change(param1:TextOperationEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.value = Number(this.valueLabel.text);
         }
      }
      
      public function ___NumericStepperComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.handleCreationComplete(param1);
         }
      }
      
      private function _NumericStepperComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc2_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(_loc2_ && _loc2_)
               {
               }
               addr66:
               return §§pop().§§slot[1];
               addr65:
            }
            addr64:
            §§goto(addr65);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(!(_loc2_ && _loc3_))
         {
            §§pop()[0] = new Binding(this,function():Number
            {
               return inputBackground.width + 6;
            },null,"valueLabel.width");
            §§goto(addr64);
         }
         §§goto(addr66);
      }
      
      [Bindable(event="propertyChange")]
      public function get inputBackground() : BriskImageDynaLib
      {
         return this._1691997336inputBackground;
      }
      
      public function set inputBackground(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1691997336inputBackground;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1691997336inputBackground = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"inputBackground",_loc2_,param1));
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._103901296minus = param1;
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
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"minus",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get plus() : MultistateButton
      {
         return this._3444122plus;
      }
      
      public function set plus(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3444122plus;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._3444122plus = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"plus",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get valueLabel() : TextInputCursorSave
      {
         return this._2025208835valueLabel;
      }
      
      public function set valueLabel(param1:TextInputCursorSave) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2025208835valueLabel;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"valueLabel",_loc2_,param1));
                  }
               }
            }
            §§goto(addr78);
         }
         this._2025208835valueLabel = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr59);
         }
         addr78:
      }
   }
}

