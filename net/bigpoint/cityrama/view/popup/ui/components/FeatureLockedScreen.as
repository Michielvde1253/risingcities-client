package net.bigpoint.cityrama.view.popup.ui.components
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.primitives.Rect;
   
   use namespace mx_internal;
   
   public class FeatureLockedScreen extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _FeatureLockedScreen_BriskImageDynaLib1:BriskImageDynaLib;
      
      private var _1055687225textLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function FeatureLockedScreen()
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
               if(_loc4_)
               {
                  addr187:
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[5]["init"](null);
                  if(!(_loc3_ && _loc3_))
                  {
                     addr176:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return FeatureLockedScreen[param1];
                     },bindings,watchers);
                     if(_loc3_)
                     {
                     }
                     addr204:
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc4_ || _loc3_)
                     {
                        addr226:
                        this.percentWidth = 100;
                        if(!_loc3_)
                        {
                           addr231:
                           this.percentHeight = 100;
                           if(_loc3_ && Boolean(this))
                           {
                           }
                           addr254:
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
                                          if(_loc3_ && _loc1_)
                                          {
                                             continue loop0;
                                          }
                                          §§push(§§newactivation());
                                          if(_loc3_)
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
                                          if(_loc3_ && _loc2_)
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
                        this.mxmlContent = [this._FeatureLockedScreen_Rect1_c(),this._FeatureLockedScreen_HGroup1_c()];
                        if(_loc4_)
                        {
                        }
                        §§goto(addr254);
                     }
                     §§push(§§newactivation());
                  }
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!_loc3_)
                  {
                     §§goto(addr204);
                  }
                  §§goto(addr231);
               }
               addr111:
               §§push(§§newactivation());
               if(!(_loc3_ && _loc1_))
               {
                  §§pop().§§slot[3] = this;
                  if(_loc4_)
                  {
                     addr124:
                     if(_watcherSetupUtil == null)
                     {
                        if(_loc4_)
                        {
                           §§push(§§newactivation());
                           if(_loc4_)
                           {
                              addr132:
                              §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_popup_ui_components_FeatureLockedScreenWatcherSetupUtil");
                              if(_loc4_ || _loc1_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_ || Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr187);
                           }
                        }
                        §§goto(addr226);
                     }
                  }
                  §§goto(addr176);
               }
               §§goto(addr187);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc3_))
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                        this.mx_internal::_bindingsBeginWithWord = {};
                        if(_loc4_)
                        {
                           super();
                           if(!_loc3_)
                           {
                              mx_internal::_document = this;
                              if(_loc3_ && _loc3_)
                              {
                              }
                           }
                           §§goto(addr124);
                        }
                        §§goto(addr231);
                     }
                     §§goto(addr176);
                  }
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§pop().§§slot[1] = this._FeatureLockedScreen_bindingsSetup();
                     if(_loc4_)
                     {
                        §§push(§§newactivation());
                        if(!(_loc3_ && _loc2_))
                        {
                           §§pop().§§slot[2] = [];
                           if(_loc4_ || _loc3_)
                           {
                           }
                           §§goto(addr176);
                        }
                        §§goto(addr132);
                     }
                     §§goto(addr226);
                  }
                  §§goto(addr187);
               }
               §§goto(addr111);
            }
            §§goto(addr226);
         }
         §§pop().§§slot[4] = 0;
         §§goto(addr231);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            FeatureLockedScreen._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr25);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               addr25:
               return;
            }
         }
         else
         {
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function _FeatureLockedScreen_Rect1_c() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(_loc2_ || _loc3_)
         {
            _loc1_.left = 0;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.right = 0;
               if(!_loc3_)
               {
                  _loc1_.top = 0;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr63);
         }
         _loc1_.bottom = 0;
         if(_loc2_)
         {
            addr63:
            _loc1_.fill = this._FeatureLockedScreen_RadialGradient1_c();
            if(!(_loc3_ && _loc2_))
            {
               addr74:
               _loc1_.initialized(this,null);
            }
            addr78:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _FeatureLockedScreen_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:RadialGradient = new RadialGradient();
         if(!_loc2_)
         {
            _loc1_.entries = [this._FeatureLockedScreen_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _FeatureLockedScreen_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.color = 16119266;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.alpha = 0.8;
            }
         }
         return _loc1_;
      }
      
      private function _FeatureLockedScreen_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr63);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.paddingLeft = 230;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.paddingTop = 100;
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr63);
               }
            }
            §§goto(addr75);
         }
         addr63:
         _loc1_.mxmlContent = [this._FeatureLockedScreen_Group2_c()];
         if(_loc2_ || _loc3_)
         {
            addr75:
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
      
      private function _FeatureLockedScreen_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.width = 284;
            if(_loc2_)
            {
               _loc1_.height = 174;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._FeatureLockedScreen_BriskImageDynaLib1_i(),this._FeatureLockedScreen_HGroup2_c()];
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr70);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr70:
         return _loc1_;
      }
      
      private function _FeatureLockedScreen_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.horizontalCenter = -15;
            if(_loc2_ || _loc2_)
            {
               _loc1_.verticalCenter = -24;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.id = "_FeatureLockedScreen_BriskImageDynaLib1";
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr89);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr89);
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr78:
            this._FeatureLockedScreen_BriskImageDynaLib1 = _loc1_;
            if(_loc2_)
            {
               addr83:
               BindingManager.executeBindings(this,"_FeatureLockedScreen_BriskImageDynaLib1",this._FeatureLockedScreen_BriskImageDynaLib1);
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _FeatureLockedScreen_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
            §§goto(addr42);
         }
         _loc1_.paddingLeft = 20;
         if(!_loc2_)
         {
            addr42:
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               addr54:
               _loc1_.mxmlContent = [this._FeatureLockedScreen_LocaLabel1_i()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr74);
               }
            }
            _loc1_.document = this;
            addr74:
            return _loc1_;
         }
         §§goto(addr54);
      }
      
      private function _FeatureLockedScreen_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 230;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.verticalCenter = -10;
               if(_loc2_)
               {
                  _loc1_.styleName = "fieldInfoHeader";
                  if(_loc2_)
                  {
                  }
                  addr68:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        addr73:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        addr83:
                        BindingManager.executeBindings(this,"textLabel",this.textLabel);
                     }
                  }
                  this.textLabel = _loc1_;
                  if(!_loc3_)
                  {
                     §§goto(addr83);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.id = "textLabel";
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr68);
         }
         §§goto(addr73);
      }
      
      private function _FeatureLockedScreen_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc2_))
         {
            §§pop().§§slot[1] = [];
            if(!(_loc3_ && _loc1_))
            {
               §§push(§§newactivation());
               if(!(_loc3_ && _loc1_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(_loc2_ || _loc3_)
                  {
                     §§pop()[0] = new Binding(this,function():BriskDynaVo
                     {
                        return new BriskDynaVo("gui_popups_paperPopup","locked_feature_postit");
                     },null,"_FeatureLockedScreen_BriskImageDynaLib1.briskDynaVo");
                  }
                  §§goto(addr75);
               }
            }
            §§push(§§newactivation());
         }
         addr75:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get textLabel() : LocaLabel
      {
         return this._1055687225textLabel;
      }
      
      public function set textLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1055687225textLabel;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr78);
         }
         this._1055687225textLabel = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textLabel",_loc2_,param1));
         addr78:
      }
   }
}

