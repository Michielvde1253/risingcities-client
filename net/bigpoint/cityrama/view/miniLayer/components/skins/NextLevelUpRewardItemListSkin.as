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
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.CustomHScrollBar;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class NextLevelUpRewardItemListSkin extends SparkSkin implements IBindingClient, IStateClient2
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
      
      public function NextLevelUpRewardItemListSkin()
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
            if(_loc3_ || _loc1_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc3_ || _loc2_)
               {
                  §§push(§§newactivation());
                  if(!_loc4_)
                  {
                     §§push(null);
                     if(_loc3_ || _loc2_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        addr65:
                        if(!_loc4_)
                        {
                           §§push(§§newactivation());
                           if(_loc3_)
                           {
                              §§push(null);
                           }
                        }
                        this.mx_internal::_bindings = [];
                        if(_loc3_)
                        {
                           addr70:
                           this.mx_internal::_watchers = [];
                           if(!(_loc4_ && _loc1_))
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc4_)
                                 {
                                 }
                                 addr130:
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
                                             addr143:
                                             §§push(§§newactivation());
                                             if(_loc4_)
                                             {
                                             }
                                             addr274:
                                             §§pop().§§slot[4] = 0;
                                          }
                                       }
                                       addr180:
                                       _watcherSetupUtil.setup(this,function(param1:String):*
                                       {
                                          return target[param1];
                                       },function(param1:String):*
                                       {
                                          return NextLevelUpRewardItemListSkin[param1];
                                       },bindings,watchers);
                                       if(_loc3_ || _loc2_)
                                       {
                                       }
                                    }
                                    addr277:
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
                                                if(!(_loc3_ || _loc3_))
                                                {
                                                   break;
                                                }
                                                §§push(§§newactivation());
                                                if(!(_loc4_ && Boolean(this)))
                                                {
                                                   §§push(§§pop().§§slot[4]);
                                                   if(_loc3_ || _loc1_)
                                                   {
                                                      §§push(uint(§§pop() + 1));
                                                      if(_loc3_ || Boolean(this))
                                                      {
                                                         §§push(§§newactivation());
                                                         if(!_loc4_)
                                                         {
                                                            §§pop().§§slot[4] = §§pop();
                                                            if(_loc4_ && _loc3_)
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
                              addr235:
                              this.mxmlContent = [this._NextLevelUpRewardItemListSkin_DataGroup1_i(),this._NextLevelUpRewardItemListSkin_CustomHScrollBar1_i()];
                              if(!_loc4_)
                              {
                                 addr244:
                                 this.currentState = "normal";
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    addr254:
                                    states = [new State({
                                       "name":"normal",
                                       "overrides":[]
                                    }),new State({
                                       "name":"disabled",
                                       "overrides":[]
                                    })];
                                    if(_loc3_)
                                    {
                                       §§goto(addr274);
                                       §§push(§§newactivation());
                                    }
                                 }
                              }
                              §§goto(addr277);
                           }
                           super();
                           if(_loc3_)
                           {
                              mx_internal::_document = this;
                              if(_loc3_)
                              {
                                 §§push(§§newactivation());
                                 if(_loc3_)
                                 {
                                 }
                                 addr125:
                                 §§pop().§§slot[2] = [];
                                 if(_loc3_)
                                 {
                                    §§goto(addr130);
                                 }
                                 §§goto(addr254);
                              }
                              §§goto(addr277);
                           }
                           §§goto(addr143);
                        }
                        addr196:
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_)
                        {
                        }
                        §§goto(addr254);
                     }
                  }
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_miniLayer_components_skins_NextLevelUpRewardItemListSkinWatcherSetupUtil");
                  if(!_loc4_)
                  {
                     §§push(§§newactivation());
                     if(_loc3_)
                     {
                        §§pop().§§slot[5]["init"](null);
                        addr156:
                        if(!(_loc4_ && _loc3_))
                        {
                           §§goto(addr180);
                        }
                        §§goto(addr244);
                     }
                     §§goto(addr143);
                  }
                  §§goto(addr196);
               }
               mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
               if(_loc3_ || _loc2_)
               {
                  §§goto(addr235);
               }
               §§goto(addr254);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc4_ && _loc1_))
            {
               §§goto(addr65);
            }
            §§goto(addr70);
         }
         §§pop().§§slot[1] = this._NextLevelUpRewardItemListSkin_bindingsSetup();
         if(_loc3_ || _loc3_)
         {
            §§push(§§newactivation());
            if(_loc3_)
            {
               §§goto(addr125);
            }
            §§goto(addr156);
         }
         §§goto(addr254);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            NextLevelUpRewardItemListSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && Boolean(param1)))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc3_)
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
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleUpdateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.hscrollerBar.scrollpositionChanged();
         }
      }
      
      private function _NextLevelUpRewardItemListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = null;
         _loc1_ = new DataGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.left = 41;
            if(_loc3_ || _loc2_)
            {
               _loc1_.right = 41;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               addr60:
               _loc1_.focusEnabled = false;
               if(_loc3_)
               {
                  _loc1_.layout = this._NextLevelUpRewardItemListSkin_HorizontalLayout1_c();
                  if(!_loc2_)
                  {
                     _loc1_.addEventListener("updateComplete",this.__dataGroup_updateComplete);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.id = "dataGroup";
                        if(_loc3_)
                        {
                        }
                        addr100:
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr115);
                     }
                  }
               }
               §§goto(addr105);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr100);
            }
            addr105:
            this.dataGroup = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr115);
            }
            addr115:
            BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            return _loc1_;
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            §§goto(addr60);
         }
         §§goto(addr100);
      }
      
      private function _NextLevelUpRewardItemListSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(!_loc2_)
         {
            _loc1_.useVirtualLayout = true;
            if(!_loc2_)
            {
               _loc1_.requestedColumnCount = 1;
               if(_loc3_)
               {
               }
               addr42:
               _loc1_.clipAndEnableScrolling = false;
            }
            §§goto(addr45);
         }
         _loc1_.gap = 10;
         if(_loc3_)
         {
            §§goto(addr42);
         }
         addr45:
         return _loc1_;
      }
      
      public function __dataGroup_updateComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleUpdateComplete(param1);
         }
      }
      
      private function _NextLevelUpRewardItemListSkin_CustomHScrollBar1_i() : CustomHScrollBar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:CustomHScrollBar = new CustomHScrollBar();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
         }
         _loc1_.setStyle("skinClass",ItemviewHbarSkin);
         if(_loc2_)
         {
            _loc1_.id = "hscrollerBar";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr79);
            }
            §§goto(addr69);
         }
         addr69:
         _loc1_.document = this;
         if(_loc2_ || _loc2_)
         {
            addr79:
            this.hscrollerBar = _loc1_;
            if(!_loc3_)
            {
               BindingManager.executeBindings(this,"hscrollerBar",this.hscrollerBar);
            }
         }
         return _loc1_;
      }
      
      private function _NextLevelUpRewardItemListSkin_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(_loc3_ || _loc2_)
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385593099dataGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._385593099dataGroup = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hscrollerBar() : CustomHScrollBar
      {
         return this._1684366319hscrollerBar;
      }
      
      public function set hscrollerBar(param1:CustomHScrollBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1684366319hscrollerBar;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1684366319hscrollerBar = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hscrollerBar",_loc2_,param1));
                  }
               }
            }
         }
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._213507019hostComponent = param1;
         if(_loc4_ || _loc3_)
         {
            §§goto(addr59);
         }
         addr73:
      }
   }
}

