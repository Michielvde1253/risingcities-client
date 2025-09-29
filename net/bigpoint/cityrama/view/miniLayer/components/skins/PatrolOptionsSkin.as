package net.bigpoint.cityrama.view.miniLayer.components.skins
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
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.CustomHScrollBar;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class PatrolOptionsSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _1684366319hscrollerBar:CustomHScrollBar;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:List;
      
      public function PatrolOptionsSkin()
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
               §§pop().§§slot[1] = §§pop();
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc1_))
                  {
                     §§push(null);
                     if(!_loc3_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(_loc4_ || _loc3_)
                        {
                           addr184:
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[5]["init"](null);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              addr201:
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return PatrolOptionsSkin[param1];
                              },bindings,watchers);
                              if(_loc4_)
                              {
                                 addr212:
                                 mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                 if(_loc4_)
                                 {
                                 }
                                 addr260:
                                 this.currentState = "normal";
                                 if(_loc4_)
                                 {
                                    addr265:
                                    states = [new State({
                                       "name":"normal",
                                       "overrides":[]
                                    }),new State({
                                       "name":"disabled",
                                       "overrides":[]
                                    })];
                                    if(_loc3_)
                                    {
                                    }
                                 }
                              }
                              addr288:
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
                                       while(true)
                                       {
                                          if(§§pop() < §§pop().§§slot[1].length)
                                          {
                                             Binding(bindings[i]).execute();
                                             if(_loc3_ && Boolean(this))
                                             {
                                                break;
                                             }
                                             §§push(§§newactivation());
                                             if(_loc3_)
                                             {
                                                continue loop1;
                                             }
                                             §§push(§§pop().§§slot[4]);
                                             if(_loc4_ || _loc2_)
                                             {
                                                §§push(uint(§§pop() + 1));
                                                if(!(_loc4_ || Boolean(this)))
                                                {
                                                   continue loop2;
                                                }
                                             }
                                             §§push(§§newactivation());
                                             if(!(_loc4_ || _loc1_))
                                             {
                                                continue;
                                             }
                                             §§pop().§§slot[4] = §§pop();
                                             if(_loc4_ || _loc1_)
                                             {
                                                break;
                                             }
                                          }
                                          return;
                                       }
                                       continue loop0;
                                    }
                                 }
                              }
                           }
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc4_)
                           {
                              addr246:
                              this.mxmlContent = [this._PatrolOptionsSkin_DataGroup1_i(),this._PatrolOptionsSkin_CustomHScrollBar1_i()];
                              if(_loc4_ || _loc3_)
                              {
                              }
                           }
                           §§goto(addr260);
                        }
                        addr285:
                        i = 0;
                        §§goto(addr288);
                     }
                  }
                  addr157:
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_components_skins_PatrolOptionsSkinWatcherSetupUtil");
                  if(!(_loc3_ && _loc3_))
                  {
                     addr176:
                     §§push(§§newactivation());
                     if(_loc4_ || _loc2_)
                     {
                        §§goto(addr184);
                     }
                     §§goto(addr285);
                  }
                  §§goto(addr288);
               }
               addr76:
               this.mx_internal::_bindingsByDestination = {};
               if(_loc4_ || _loc3_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!_loc3_)
                  {
                     super();
                     if(!(_loc3_ && _loc3_))
                     {
                        mx_internal::_document = this;
                        if(_loc4_)
                        {
                           §§push(§§newactivation());
                           if(!_loc3_)
                           {
                              §§pop().§§slot[1] = this._PatrolOptionsSkin_bindingsSetup();
                              if(!(_loc3_ && _loc1_))
                              {
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                 }
                                 addr134:
                                 §§pop().§§slot[3] = this;
                                 if(_loc4_ || _loc2_)
                                 {
                                 }
                                 §§goto(addr246);
                              }
                              §§goto(addr176);
                           }
                           §§goto(addr285);
                        }
                        §§goto(addr265);
                     }
                  }
                  addr154:
                  §§push(§§newactivation());
                  if(!_loc3_)
                  {
                     §§goto(addr157);
                  }
                  §§goto(addr285);
               }
               if(_watcherSetupUtil == null)
               {
                  if(_loc4_ || _loc1_)
                  {
                     §§goto(addr154);
                  }
                  §§goto(addr212);
               }
               §§goto(addr201);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc4_ || _loc3_)
            {
               this.mx_internal::_bindings = [];
               if(_loc4_ || _loc1_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     §§goto(addr76);
                  }
                  §§goto(addr201);
               }
               addr131:
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§goto(addr134);
               }
               §§goto(addr157);
            }
            §§goto(addr212);
         }
         §§pop().§§slot[2] = [];
         if(!_loc3_)
         {
            §§goto(addr131);
         }
         §§goto(addr184);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            PatrolOptionsSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                     return;
                  }
               }
               §§goto(addr44);
            }
         }
         this.__moduleFactoryInitialized = true;
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function handleUpdateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.hscrollerBar);
            if(!_loc2_)
            {
               §§pop().scrollpositionChanged();
               if(_loc3_ || Boolean(param1))
               {
                  §§push(this.hscrollerBar);
                  if(_loc3_ || Boolean(this))
                  {
                     if(!§§pop().decrementButton.toolTip)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§push(this.hscrollerBar);
                           if(_loc3_)
                           {
                           }
                           addr92:
                           if(!§§pop().incrementButton.toolTip)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr110);
                        }
                     }
                  }
                  §§goto(addr99);
               }
               §§goto(addr76);
            }
            §§pop().decrementButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.leftArrow"));
            if(!_loc2_)
            {
               addr76:
               §§push(this.hscrollerBar);
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr92);
               }
               §§goto(addr99);
            }
         }
         addr99:
         §§pop().incrementButton.toolTip = ResourceManager.getInstance().getString(String("rcl.tooltips.architecturalBook"),String("rcl.tooltips.architecturalBook.rightArrow"));
         addr110:
         this.hscrollerBar;
      }
      
      private function _PatrolOptionsSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.left = 41;
            if(_loc2_)
            {
            }
            addr112:
            BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            §§goto(addr118);
         }
         _loc1_.right = 41;
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.focusEnabled = false;
               if(!_loc2_)
               {
                  _loc1_.layout = this._PatrolOptionsSkin_HorizontalLayout1_c();
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr118);
               }
               _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
               if(_loc3_)
               {
                  _loc1_.id = "dataGroup";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc2_)
                           {
                           }
                        }
                        addr118:
                        return _loc1_;
                     }
                  }
               }
            }
            §§goto(addr112);
         }
         this.dataGroup = _loc1_;
         if(_loc3_ || _loc3_)
         {
         }
         §§goto(addr112);
      }
      
      private function _PatrolOptionsSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.useVirtualLayout = true;
            if(_loc3_)
            {
               _loc1_.requestedColumnCount = 1;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr67);
            }
         }
         _loc1_.gap = 0;
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.clipAndEnableScrolling = false;
         }
         addr67:
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleUpdateComplete(param1);
         }
      }
      
      private function _PatrolOptionsSkin_CustomHScrollBar1_i() : CustomHScrollBar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:CustomHScrollBar = new CustomHScrollBar();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = -20;
                  if(!_loc3_)
                  {
                     _loc1_.setStyle("skinClass",ItemviewHbarSkin);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr84);
                  }
               }
            }
            _loc1_.id = "hscrollerBar";
            if(_loc2_ || _loc2_)
            {
            }
            addr79:
            _loc1_.document = this;
            if(_loc2_)
            {
               §§goto(addr84);
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr79);
            }
            §§goto(addr94);
         }
         addr84:
         this.hscrollerBar = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            addr94:
            BindingManager.executeBindings(this,"hscrollerBar",this.hscrollerBar);
         }
         return _loc1_;
      }
      
      private function _PatrolOptionsSkin_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_[0] = new Binding(this,null,null,"hscrollerBar.viewport","dataGroup");
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385593099dataGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._385593099dataGroup = param1;
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hscrollerBar() : CustomHScrollBar
      {
         return this._1684366319hscrollerBar;
      }
      
      public function set hscrollerBar(param1:CustomHScrollBar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684366319hscrollerBar;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1684366319hscrollerBar = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hscrollerBar",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._213507019hostComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
         }
      }
   }
}

