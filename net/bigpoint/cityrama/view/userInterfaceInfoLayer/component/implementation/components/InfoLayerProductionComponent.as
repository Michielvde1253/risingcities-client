package net.bigpoint.cityrama.view.userInterfaceInfoLayer.component.implementation.components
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
   import mx.styles.*;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.InfoLayerConfigPlayfieldItemVo;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.layouts.TileLayout;
   
   use namespace mx_internal;
   
   public class InfoLayerProductionComponent extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      public var _InfoLayerProductionComponent_LocaLabel1:LocaLabel;
      
      private var _545452088productionItemsGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:InfoLayerConfigPlayfieldItemVo;
      
      private var _dataDirty:Boolean;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function InfoLayerProductionComponent()
      {
         var bindings:Array;
         var watchers:Array;
         var target:Object;
         var i:uint;
         var watcherSetupUtilClass:Object;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc2_))
         {
            §§push(null);
            if(!_loc3_)
            {
               §§pop().§§slot[3] = §§pop();
               addr262:
               if(!_loc3_)
               {
                  addr121:
                  §§push(§§newactivation());
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = [];
                  if(!_loc3_)
                  {
                     addr126:
                     §§push(§§newactivation());
                     if(_loc4_)
                     {
                     }
                     addr159:
                     §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_userInterfaceInfoLayer_component_implementation_components_InfoLayerProductionComponentWatcherSetupUtil");
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                           addr174:
                           §§pop().§§slot[5]["init"](null);
                           if(_loc4_ || Boolean(this))
                           {
                              addr191:
                              _watcherSetupUtil.setup(this,function(param1:String):*
                              {
                                 return target[param1];
                              },function(param1:String):*
                              {
                                 return InfoLayerProductionComponent[param1];
                              },bindings,watchers);
                              if(_loc4_)
                              {
                              }
                              addr241:
                              this.percentWidth = 100;
                              if(_loc4_ || _loc2_)
                              {
                                 addr251:
                                 this.mxmlContent = [this._InfoLayerProductionComponent_VGroup1_c()];
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                        }
                        addr259:
                        §§pop().§§slot[4] = 0;
                     }
                     mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                     if(!_loc3_)
                     {
                        addr219:
                        mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                        if(!(_loc3_ && _loc1_))
                        {
                           §§goto(addr241);
                        }
                     }
                  }
                  §§goto(addr259);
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
                              if(!_loc4_)
                              {
                                 continue loop1;
                              }
                              §§push(§§pop().§§slot[4]);
                              if(!(_loc4_ || _loc2_))
                              {
                                 break;
                              }
                              §§push(uint(§§pop() + 1));
                              if(!_loc4_)
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(!(_loc4_ || _loc1_))
                              {
                                 continue;
                              }
                              §§pop().§§slot[4] = §§pop();
                              if(_loc4_ || _loc3_)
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
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               this.mx_internal::_bindings = [];
               if(_loc4_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc4_)
                     {
                     }
                     §§goto(addr219);
                  }
                  this.mx_internal::_bindingsBeginWithWord = {};
                  if(!(_loc3_ && _loc2_))
                  {
                     super();
                     if(!(_loc3_ && _loc3_))
                     {
                        mx_internal::_document = this;
                        if(_loc4_ || Boolean(this))
                        {
                        }
                        §§goto(addr262);
                     }
                     addr118:
                     §§push(§§newactivation());
                     if(!_loc3_)
                     {
                        §§goto(addr121);
                     }
                     §§goto(addr174);
                  }
                  §§goto(addr121);
               }
               §§push(§§newactivation());
               if(!(_loc3_ && Boolean(this)))
               {
                  §§pop().§§slot[1] = this._InfoLayerProductionComponent_bindingsSetup();
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr118);
                  }
               }
               §§goto(addr121);
            }
            §§goto(addr126);
         }
         §§pop().§§slot[3] = this;
         if(!(_loc3_ && _loc1_))
         {
            if(_watcherSetupUtil == null)
            {
               if(_loc4_ || _loc2_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§goto(addr159);
                  }
                  §§goto(addr259);
               }
               §§goto(addr251);
            }
         }
         §§goto(addr191);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            InfoLayerProductionComponent._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr46);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr46);
         }
         addr46:
         this.__moduleFactoryInitialized = true;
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
      
      public function set data(param1:InfoLayerConfigPlayfieldItemVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._data = param1;
            if(!(_loc2_ && Boolean(this)))
            {
               this._dataDirty = true;
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:ConfigGoodDTO = null;
         var _loc2_:BriskImageDynaLib = null;
         if(!_loc6_)
         {
            super.commitProperties();
            if(_loc5_)
            {
               if(this._dataDirty)
               {
                  if(_loc6_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr115);
            }
            this.visible = this.includeInLayout = this._data.goodsProduced.length > 0;
            addr61:
            for each(_loc1_ in this._data.goodsProduced)
            {
               _loc2_ = new BriskImageDynaLib();
               if(!_loc6_)
               {
                  §§push(_loc2_);
                  §§push(§§findproperty(BriskDynaVo));
                  §§push(BriskDynaVo.LIB_SMALL_GOOD_ICONS);
                  §§push("small_");
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(§§pop() + _loc1_.gfxId);
                  }
                  §§pop().briskDynaVo = new §§pop().BriskDynaVo(§§pop(),§§pop());
                  if(!_loc6_)
                  {
                     this.productionItemsGroup.addElement(_loc2_);
                  }
               }
            }
            addr115:
            return;
            addr40:
         }
         this._dataDirty = false;
         if(!_loc6_)
         {
            §§goto(addr40);
         }
         §§goto(addr61);
      }
      
      private function _InfoLayerProductionComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._InfoLayerProductionComponent_LocaLabel1_i(),this._InfoLayerProductionComponent_Group2_i()];
                  if(_loc3_)
                  {
                  }
               }
               addr63:
               _loc1_.document = this;
            }
            §§goto(addr66);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr63);
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _InfoLayerProductionComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc3_)
            {
            }
            §§goto(addr72);
         }
         _loc1_.styleName = "infoLabelLeft";
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.id = "_InfoLayerProductionComponent_LocaLabel1";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr72);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr72);
               }
               addr72:
               _loc1_.document = this;
               if(!(_loc2_ && _loc3_))
               {
                  addr89:
                  this._InfoLayerProductionComponent_LocaLabel1 = _loc1_;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     BindingManager.executeBindings(this,"_InfoLayerProductionComponent_LocaLabel1",this._InfoLayerProductionComponent_LocaLabel1);
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr89);
      }
      
      private function _InfoLayerProductionComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 200;
            if(_loc3_ || _loc3_)
            {
               _loc1_.layout = this._InfoLayerProductionComponent_TileLayout1_c();
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "productionItemsGroup";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr96);
            }
            _loc1_.document = this;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr96);
         }
         this.productionItemsGroup = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"productionItemsGroup",this.productionItemsGroup);
         }
         addr96:
         return _loc1_;
      }
      
      private function _InfoLayerProductionComponent_TileLayout1_c() : TileLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TileLayout = new TileLayout();
         if(!_loc2_)
         {
            _loc1_.orientation = "rows";
            if(_loc3_)
            {
               _loc1_.horizontalGap = 2;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr69);
            }
            _loc1_.verticalGap = 2;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.paddingLeft = 20;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr69);
         }
         addr69:
         _loc1_.horizontalAlign = "center";
         return _loc1_;
      }
      
      private function _InfoLayerProductionComponent_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_ || Boolean(this))
         {
            §§pop().§§slot[1] = [];
            if(_loc3_ || _loc1_)
            {
               §§push(§§newactivation());
               if(_loc3_ || _loc3_)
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
         if(!_loc2_)
         {
            §§pop()[0] = new Binding(this,function():String
            {
               var _loc1_:* = LocaUtils.getString("rcl.guiinfolayer.playfielditems","rcl.guiinfolayer.playfielditems.products.label");
               return _loc1_ == undefined ? null : String(_loc1_);
            },null,"_InfoLayerProductionComponent_LocaLabel1.text");
            §§goto(addr69);
         }
         §§goto(addr71);
      }
      
      [Bindable(event="propertyChange")]
      public function get productionItemsGroup() : Group
      {
         return this._545452088productionItemsGroup;
      }
      
      public function set productionItemsGroup(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._545452088productionItemsGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._545452088productionItemsGroup = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"productionItemsGroup",_loc2_,param1));
         addr62:
      }
   }
}

