package net.bigpoint.cityrama.view.common.components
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
   import mx.states.SetProperty;
   import mx.states.State;
   import mx.styles.*;
   import spark.components.supportClasses.ItemRenderer;
   
   use namespace mx_internal;
   
   public class PagingItemRenderer extends ItemRenderer implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1300670980_PagingItemRenderer_LocaLabel1:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function PagingItemRenderer()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc3_))
         {
            §§push(null);
            if(_loc4_)
            {
               §§pop().§§slot[1] = §§pop();
               if(_loc4_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§push(null);
                     if(_loc4_ || _loc2_)
                     {
                     }
                     addr57:
                     §§pop().§§slot[5] = §§pop();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        this.mx_internal::_bindings = [];
                        if(!(_loc3_ && _loc3_))
                        {
                           addr76:
                           this.mx_internal::_watchers = [];
                           if(_loc4_ || _loc3_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 addr251:
                                 if(_loc4_)
                                 {
                                    super();
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       mx_internal::_document = this;
                                       if(_loc3_)
                                       {
                                       }
                                       addr321:
                                       §§push(§§newactivation());
                                    }
                                 }
                                 this.autoDrawBackground = false;
                                 if(_loc4_)
                                 {
                                 }
                                 addr325:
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
                                                if(_loc3_)
                                                {
                                                   continue loop0;
                                                }
                                                §§push(§§newactivation());
                                                if(_loc3_)
                                                {
                                                   continue loop1;
                                                }
                                                §§push(§§pop().§§slot[4]);
                                                if(_loc3_)
                                                {
                                                   break;
                                                }
                                                §§push(uint(§§pop() + 1));
                                                if(!(_loc4_ || Boolean(this)))
                                                {
                                                   break;
                                                }
                                                §§push(§§newactivation());
                                                if(!_loc4_)
                                                {
                                                   continue;
                                                }
                                                §§pop().§§slot[4] = §§pop();
                                                if(_loc4_ || Boolean(this))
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
                              this.mxmlContent = [this._PagingItemRenderer_LocaLabel1_i()];
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 addr268:
                                 this.currentState = "normal";
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr321);
                              }
                              §§goto(addr325);
                           }
                        }
                        addr273:
                        this.addEventListener("click",this.___PagingItemRenderer_ItemRenderer1_click);
                        if(_loc4_ || _loc1_)
                        {
                           addr285:
                           states = [new State({
                              "name":"normal",
                              "overrides":[]
                           }),new State({
                              "name":"disabled",
                              "overrides":[]
                           }),new State({
                              "name":"selected",
                              "overrides":[new SetProperty().initializeFromObject({
                                 "target":"_PagingItemRenderer_LocaLabel1",
                                 "name":"styleName",
                                 "value":"pagingTextSelected"
                              })]
                           })];
                           if(_loc4_)
                           {
                           }
                           §§goto(addr325);
                        }
                        §§goto(addr321);
                     }
                     addr201:
                     _watcherSetupUtil.setup(this,function(param1:String):*
                     {
                        return target[param1];
                     },function(param1:String):*
                     {
                        return PagingItemRenderer[param1];
                     },bindings,watchers);
                     if(!_loc3_)
                     {
                        mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                        if(_loc4_ || _loc2_)
                        {
                           mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                           if(_loc3_)
                           {
                           }
                           §§goto(addr251);
                        }
                        §§goto(addr273);
                     }
                     §§goto(addr268);
                  }
                  addr322:
                  §§pop().§§slot[4] = 0;
                  §§goto(addr251);
               }
               §§push(§§newactivation());
               if(_loc4_)
               {
               }
               §§pop().§§slot[5]["init"](null);
               addr177:
               if(!(_loc3_ && _loc2_))
               {
                  §§goto(addr201);
               }
               §§goto(addr285);
            }
            §§pop().§§slot[3] = §§pop();
            if(!(_loc3_ && _loc2_))
            {
               §§push(§§newactivation());
               if(!_loc3_)
               {
                  §§goto(addr57);
                  §§push(null);
               }
            }
            §§goto(addr76);
         }
         §§pop().§§slot[1] = this._PagingItemRenderer_bindingsSetup();
         if(_loc4_ || _loc3_)
         {
            §§push(§§newactivation());
            if(!(_loc3_ && _loc2_))
            {
               §§pop().§§slot[2] = [];
               if(!_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                  }
                  addr167:
                  §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_common_components_PagingItemRendererWatcherSetupUtil");
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§goto(addr177);
                     }
                     §§goto(addr322);
                  }
                  §§goto(addr251);
               }
               addr159:
               if(_watcherSetupUtil == null)
               {
                  if(!_loc3_)
                  {
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§goto(addr167);
                     }
                     §§goto(addr322);
                  }
                  §§goto(addr268);
               }
               §§goto(addr57);
            }
            §§pop().§§slot[3] = this;
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr159);
            }
         }
         §§goto(addr321);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            PagingItemRenderer._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            super.moduleFactory = param1;
            if(!(_loc3_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
            return;
         }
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
      
      private function handleClick() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            if(!this.selected)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr39);
         }
         dispatchEvent(new Event("rendererClick",true));
         addr39:
      }
      
      private function _PagingItemRenderer_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "pagingTextNormal";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.id = "_PagingItemRenderer_LocaLabel1";
               if(!_loc3_)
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
                  }
               }
            }
            §§goto(addr79);
         }
         this._PagingItemRenderer_LocaLabel1 = _loc1_;
         if(!(_loc3_ && _loc3_))
         {
            BindingManager.executeBindings(this,"_PagingItemRenderer_LocaLabel1",this._PagingItemRenderer_LocaLabel1);
         }
         addr79:
         return _loc1_;
      }
      
      public function ___PagingItemRenderer_ItemRenderer1_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleClick();
         }
      }
      
      private function _PagingItemRenderer_bindingsSetup() : Array
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Array = [];
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_[0] = new Binding(this,null,null,"_PagingItemRenderer_LocaLabel1.text","data");
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get _PagingItemRenderer_LocaLabel1() : LocaLabel
      {
         return this._1300670980_PagingItemRenderer_LocaLabel1;
      }
      
      public function set _PagingItemRenderer_LocaLabel1(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1300670980_PagingItemRenderer_LocaLabel1;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1300670980_PagingItemRenderer_LocaLabel1 = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_PagingItemRenderer_LocaLabel1",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

