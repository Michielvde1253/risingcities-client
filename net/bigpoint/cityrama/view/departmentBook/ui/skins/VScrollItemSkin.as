package net.bigpoint.cityrama.view.departmentBook.ui.skins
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import spark.components.DataGroup;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VScrollBar;
   import spark.layouts.VerticalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class VScrollItemSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _1618627376verticalScrollBar:VScrollBar;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:List;
      
      public function VScrollItemSkin()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(§§newactivation());
         if(!_loc4_)
         {
            §§push(null);
            if(_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc4_)
               {
                  §§push(§§newactivation());
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(null);
                     if(!(_loc4_ && _loc2_))
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(_loc3_)
                        {
                        }
                        addr85:
                        super();
                        if(!_loc4_)
                        {
                           mx_internal::_document = this;
                           if(_loc3_)
                           {
                              addr98:
                              §§push(§§newactivation());
                              if(_loc3_)
                              {
                                 addr101:
                                 §§pop().§§slot[1] = this._VScrollItemSkin_bindingsSetup();
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    addr287:
                                    §§push(§§newactivation());
                                    if(!_loc4_)
                                    {
                                       §§pop().§§slot[2] = [];
                                       if(!_loc4_)
                                       {
                                          addr120:
                                          §§push(§§newactivation());
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                       addr206:
                                       mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                       if(_loc3_)
                                       {
                                          addr223:
                                          mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                       addr262:
                                       states = [new State({
                                          "name":"normal",
                                          "overrides":[]
                                       }),new State({
                                          "name":"disabled",
                                          "overrides":[]
                                       })];
                                       if(_loc3_ || Boolean(this))
                                       {
                                          addr286:
                                          §§push(§§newactivation());
                                       }
                                    }
                                    §§pop().§§slot[4] = 0;
                                 }
                                 addr290:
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
                                             if(_loc3_ || Boolean(this))
                                             {
                                                §§push(§§pop().§§slot[4]);
                                                if(_loc3_)
                                                {
                                                   §§push(uint(§§pop() + 1));
                                                   if(!_loc3_)
                                                   {
                                                      continue loop2;
                                                   }
                                                }
                                                §§push(§§newactivation());
                                                if(_loc3_ || _loc1_)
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
                           }
                           addr158:
                           §§push(§§newactivation());
                           if(_loc3_ || _loc3_)
                           {
                           }
                           §§goto(addr287);
                        }
                        addr240:
                        this.mxmlContent = [this._VScrollItemSkin_HGroup1_c()];
                        if(_loc3_ || _loc1_)
                        {
                           this.currentState = "normal";
                           if(_loc4_ && _loc3_)
                           {
                           }
                           §§goto(addr290);
                        }
                        §§goto(addr262);
                     }
                  }
                  addr173:
                  §§pop().§§slot[5]["init"](null);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     addr190:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return VScrollItemSkin[param1];
                     },bindings,watchers);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§goto(addr206);
                     }
                     §§goto(addr240);
                  }
                  §§goto(addr286);
               }
               §§push(§§newactivation());
               if(!_loc4_)
               {
                  §§push(null);
               }
               §§goto(addr101);
            }
            §§pop().§§slot[5] = §§pop();
            if(_loc3_ || _loc2_)
            {
               this.mx_internal::_bindings = [];
               if(!_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(_loc3_)
                  {
                  }
               }
               this.mx_internal::_bindingsByDestination = {};
               if(_loc3_ || _loc3_)
               {
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(_loc3_)
                  {
                  }
                  §§goto(addr120);
               }
               §§goto(addr98);
            }
            §§goto(addr85);
         }
         §§pop().§§slot[3] = this;
         if(_loc3_)
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc3_ || _loc2_)
               {
                  §§push(§§newactivation());
                  if(_loc3_ || Boolean(this))
                  {
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_departmentBook_ui_skins_VScrollItemSkinWatcherSetupUtil");
                     if(!(_loc4_ && _loc1_))
                     {
                        §§goto(addr158);
                     }
                     §§goto(addr206);
                  }
                  §§goto(addr173);
               }
               §§goto(addr286);
            }
            §§goto(addr190);
         }
         §§goto(addr223);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && VScrollItemSkin))
         {
            VScrollItemSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(!_loc1_)
            {
               if(this._isDirty)
               {
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
            }
            this._isDirty = false;
         }
      }
      
      private function _VScrollItemSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               §§goto(addr70);
            }
            _loc1_.mxmlContent = [this._VScrollItemSkin_DataGroup1_i(),this._VScrollItemSkin_VScrollBar1_i()];
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            §§goto(addr70);
         }
         _loc1_.document = this;
         addr70:
         return _loc1_;
      }
      
      private function _VScrollItemSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr74);
         }
         _loc1_.layout = this._VScrollItemSkin_VerticalLayout1_c();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "dataGroup";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            addr74:
            this.dataGroup = _loc1_;
            if(_loc2_ || _loc3_)
            {
               addr84:
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            }
            return _loc1_;
         }
         §§goto(addr84);
      }
      
      private function _VScrollItemSkin_VerticalLayout1_c() : VerticalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(_loc2_)
         {
            _loc1_.gap = 2;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "left";
               if(_loc2_)
               {
                  _loc1_.clipAndEnableScrolling = true;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr44);
            }
         }
         _loc1_.useVirtualLayout = true;
         addr44:
         return _loc1_;
      }
      
      private function _VScrollItemSkin_VScrollBar1_i() : VScrollBar
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VScrollBar = new VScrollBar();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr56);
         }
         _loc1_.styleName = "characterScrollBar";
         if(_loc2_ || _loc3_)
         {
            _loc1_.id = "verticalScrollBar";
            if(_loc2_)
            {
               §§goto(addr56);
            }
            §§goto(addr83);
         }
         addr56:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
            }
            §§goto(addr89);
         }
         this.verticalScrollBar = _loc1_;
         if(!(_loc3_ && _loc2_))
         {
            addr83:
            BindingManager.executeBindings(this,"verticalScrollBar",this.verticalScrollBar);
         }
         addr89:
         return _loc1_;
      }
      
      private function _VScrollItemSkin_bindingsSetup() : Array
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Array = [];
         if(!_loc3_)
         {
            _loc1_[0] = new Binding(this,null,null,"verticalScrollBar.viewport","dataGroup");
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._385593099dataGroup = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get verticalScrollBar() : VScrollBar
      {
         return this._1618627376verticalScrollBar;
      }
      
      public function set verticalScrollBar(param1:VScrollBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1618627376verticalScrollBar;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1618627376verticalScrollBar = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"verticalScrollBar",_loc2_,param1));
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._213507019hostComponent = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
         }
         addr63:
      }
   }
}

