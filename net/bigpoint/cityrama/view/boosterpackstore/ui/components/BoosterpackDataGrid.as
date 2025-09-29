package net.bigpoint.cityrama.view.boosterpackstore.ui.components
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
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.core.mx_internal;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.resources.ResourceManager;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.boosterpack.BoosterpackBookProxy;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.view.boosterpackstore.ui.skins.BoosterpackListSkin;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.popup.ui.components.FeatureLockedScreen;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.UiInfolayerAlignmentLine;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.List;
   import spark.components.VGroup;
   
   use namespace mx_internal;
   
   public class BoosterpackDataGrid extends Group implements IBindingClient
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _1684755691flavorText:LocaLabel;
      
      private var _1177280081itemList:List;
      
      private var _2016210966lockedScreen:FeatureLockedScreen;
      
      private var _1583055797sublevelItemList:List;
      
      private var _1218573432uiInfolayerAlignmentLine:UiInfolayerAlignmentLine;
      
      private var _878929322uiInfolayerAlignmentLine2:UiInfolayerAlignmentLine;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:Vector.<BoosterpackVo>;
      
      private var _isDirty:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      public function BoosterpackDataGrid()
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
               if(_loc4_)
               {
                  addr111:
                  §§push(§§newactivation());
                  if(_loc4_ || _loc1_)
                  {
                     §§push(null);
                  }
                  §§pop().§§slot[2] = [];
                  if(_loc4_ || Boolean(this))
                  {
                     addr121:
                     §§push(§§newactivation());
                     if(_loc4_ || Boolean(this))
                     {
                        §§pop().§§slot[3] = this;
                        if(_loc4_)
                        {
                           if(_watcherSetupUtil == null)
                           {
                              if(_loc4_ || _loc2_)
                              {
                                 addr144:
                                 §§push(§§newactivation());
                                 if(_loc4_)
                                 {
                                 }
                              }
                           }
                        }
                        addr236:
                        this.percentWidth = 100;
                        if(!_loc3_)
                        {
                           addr241:
                           this.percentHeight = 100;
                           if(_loc3_ && _loc2_)
                           {
                           }
                           i = 0;
                           addr277:
                        }
                        addr281:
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
                                    if(_loc3_)
                                    {
                                       break;
                                    }
                                    §§push(§§newactivation());
                                    if(!_loc3_)
                                    {
                                       §§push(§§pop().§§slot[4]);
                                       if(!_loc3_)
                                       {
                                          §§push(uint(§§pop() + 1));
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§push(§§newactivation());
                                             if(!_loc3_)
                                             {
                                                §§pop().§§slot[4] = §§pop();
                                                if(!_loc4_)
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
                     addr169:
                     §§pop().§§slot[5]["init"](null);
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     §§goto(addr277);
                  }
                  addr251:
                  this.mxmlContent = [this._BoosterpackDataGrid_VGroup1_c(),this._BoosterpackDataGrid_FeatureLockedScreen1_i()];
                  if(!(_loc3_ && _loc3_))
                  {
                     addr265:
                     this.addEventListener("creationComplete",this.___BoosterpackDataGrid_Group1_creationComplete);
                     if(_loc4_ || _loc2_)
                     {
                     }
                     §§goto(addr281);
                  }
                  §§goto(addr277);
               }
               _watcherSetupUtil.setup(this,function(param1:String):*
               {
                  return target[param1];
               },function(param1:String):*
               {
                  return BoosterpackDataGrid[param1];
               },bindings,watchers);
               if(_loc4_)
               {
                  mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                  if(!(_loc3_ && _loc2_))
                  {
                     mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr251);
                  }
               }
               §§goto(addr236);
            }
            §§pop().§§slot[5] = §§pop();
            if(!(_loc3_ && Boolean(this)))
            {
               this.mx_internal::_bindings = [];
               if(!_loc3_)
               {
                  this.mx_internal::_watchers = [];
                  if(!_loc3_)
                  {
                     this.mx_internal::_bindingsByDestination = {};
                     if(_loc3_ && _loc1_)
                     {
                     }
                     §§goto(addr241);
                  }
                  addr108:
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§goto(addr111);
                  }
                  §§goto(addr169);
               }
               addr80:
               mx_internal::_document = this;
               if(_loc4_ || _loc1_)
               {
                  §§push(§§newactivation());
                  if(_loc4_)
                  {
                     §§pop().§§slot[1] = this._BoosterpackDataGrid_bindingsSetup();
                     if(_loc4_ || _loc1_)
                     {
                        §§goto(addr108);
                     }
                     §§goto(addr121);
                  }
               }
               §§goto(addr241);
            }
            this.mx_internal::_bindingsBeginWithWord = {};
            if(!_loc3_)
            {
               super();
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr80);
               }
               §§goto(addr144);
            }
            §§goto(addr108);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_boosterpackstore_ui_components_BoosterpackDataGridWatcherSetupUtil");
         if(!_loc3_)
         {
            §§push(§§newactivation());
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr121);
            }
            §§goto(addr241);
         }
         §§goto(addr265);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            BoosterpackDataGrid._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr38);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc2_)
            {
               addr38:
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
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this.flavorText.text = ResourceManager.getInstance().getString(String("rcl.booklayer.boosterpackStore"),String("rcl.booklayer.boosterpackStore.flavour"));
         }
      }
      
      public function set data(param1:Vector.<BoosterpackVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  this._isDirty = true;
                  if(_loc2_ && Boolean(param1))
                  {
                  }
               }
               this._data = param1;
               if(_loc2_ && _loc3_)
               {
               }
            }
            §§goto(addr65);
         }
         invalidateProperties();
         addr65:
      }
      
      public function locked(param1:int) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            this.mouseEnabled = this.mouseChildren = false;
            if(_loc4_)
            {
            }
            addr63:
            this.lockedScreen.textLabel.text = LocaUtils.getString("rcl.booklayer.lockedFeature","rcl.booklayer.lockedFeature.boosterpackstore",[param1]);
            addr71:
            return;
            addr61:
         }
         §§push(this.lockedScreen);
         if(!(_loc3_ && Boolean(this)))
         {
            §§pop().includeInLayout = this.lockedScreen.visible = true;
            if(_loc4_)
            {
               §§goto(addr61);
            }
            §§goto(addr71);
         }
         §§goto(addr63);
      }
      
      override protected function commitProperties() : void
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc1_:ArrayCollection = null;
         var _loc2_:ArrayCollection = null;
         var _loc3_:BoosterpackVo = null;
         var _loc4_:ConfigOutputDTO = null;
         if(_loc8_ || Boolean(_loc3_))
         {
            super.commitProperties();
            if(_loc8_)
            {
               §§push(Boolean(this._data));
               if(_loc8_ || Boolean(_loc1_))
               {
                  §§goto(addr64);
               }
               §§pop();
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  §§push(this._isDirty);
                  if(!_loc7_)
                  {
                     §§goto(addr63);
                  }
                  §§goto(addr64);
               }
            }
            §§goto(addr77);
         }
         this._isDirty = false;
         addr77:
         _loc1_ = new ArrayCollection();
         _loc2_ = new ArrayCollection();
         for each(_loc3_ in this._data)
         {
            if(_loc8_ || Boolean(_loc1_))
            {
               if(_loc3_.type != BoosterpackBookProxy.SUBLEVEL_BOOSTER)
               {
                  _loc1_.addItem(_loc3_);
                  continue;
               }
               if(!_loc8_)
               {
                  continue;
               }
               _loc2_.addItem(_loc3_);
               if(_loc7_)
               {
                  continue;
               }
            }
         }
         _loc4_ = new ConfigOutputDTO({
            "t":"RESOURCE",
            "cid":1,
            "o":1
         });
         if(_loc8_)
         {
            this.sublevelItemList.dataProvider = _loc2_;
            if(_loc7_)
            {
            }
            §§goto(addr64);
         }
         this.itemList.dataProvider = _loc1_;
         addr64:
         if(§§pop())
         {
            if(_loc7_)
            {
            }
            addr63:
            §§push(§§pop());
         }
         if(§§pop())
         {
            if(_loc8_)
            {
            }
         }
      }
      
      private function _BoosterpackDataGrid_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.paddingLeft = 6;
               if(_loc3_)
               {
               }
               addr61:
               _loc1_.gap = 10;
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr71:
                  _loc1_.verticalAlign = "middle";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     addr81:
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_)
                     {
                        _loc1_.mxmlContent = [this._BoosterpackDataGrid_LocaLabel1_i(),this._BoosterpackDataGrid_Group2_c(),this._BoosterpackDataGrid_Group3_c()];
                        if(!_loc3_)
                        {
                           addr104:
                           if(!_loc1_.document)
                           {
                              if(_loc2_ || _loc2_)
                              {
                              }
                           }
                        }
                     }
                  }
                  §§goto(addr117);
               }
            }
            _loc1_.document = this;
            addr117:
            return _loc1_;
         }
         _loc1_.paddingRight = 6;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.bottom = 10;
               if(!_loc3_)
               {
                  §§goto(addr61);
               }
               §§goto(addr104);
            }
            §§goto(addr71);
         }
         §§goto(addr81);
      }
      
      private function _BoosterpackDataGrid_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 700;
            if(!_loc2_)
            {
               _loc1_.height = 25;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.styleName = "flavorText";
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr79);
            }
            addr62:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc2_))
               {
                  addr79:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                     addr84:
                     this.flavorText = _loc1_;
                     if(!_loc2_)
                     {
                        addr89:
                        BindingManager.executeBindings(this,"flavorText",this.flavorText);
                     }
                  }
                  return _loc1_;
               }
               §§goto(addr89);
            }
            §§goto(addr84);
         }
         _loc1_.id = "flavorText";
         if(!_loc2_)
         {
            §§goto(addr62);
         }
         §§goto(addr84);
      }
      
      private function _BoosterpackDataGrid_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 150;
            if(_loc3_)
            {
               _loc1_.width = 470;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._BoosterpackDataGrid_List1_i(),this._BoosterpackDataGrid_UiInfolayerAlignmentLine1_i()];
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _BoosterpackDataGrid_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || _loc3_)
         {
            _loc1_.itemRenderer = this._BoosterpackDataGrid_ClassFactory1_c();
            if(_loc3_)
            {
               _loc1_.height = 150;
               if(!_loc2_)
               {
                  _loc1_.width = 470;
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            _loc1_.setStyle("skinClass",BoosterpackListSkin);
            if(_loc3_)
            {
               _loc1_.id = "sublevelItemList";
               if(_loc2_)
               {
               }
            }
            §§goto(addr112);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr112);
         }
         this.sublevelItemList = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
            BindingManager.executeBindings(this,"sublevelItemList",this.sublevelItemList);
         }
         addr112:
         return _loc1_;
      }
      
      private function _BoosterpackDataGrid_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_)
         {
            _loc1_.generator = BoosterpackItemRenderer;
         }
         return _loc1_;
      }
      
      private function _BoosterpackDataGrid_UiInfolayerAlignmentLine1_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.left = 0;
            if(_loc3_)
            {
               _loc1_.top = 150;
               if(_loc3_)
               {
               }
               addr74:
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
                  addr84:
                  this.uiInfolayerAlignmentLine = _loc1_;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr95);
               }
               §§goto(addr89);
            }
            addr52:
            _loc1_.id = "uiInfolayerAlignmentLine";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr89:
                  BindingManager.executeBindings(this,"uiInfolayerAlignmentLine",this.uiInfolayerAlignmentLine);
                  addr95:
                  return _loc1_;
               }
               §§goto(addr84);
            }
            §§goto(addr74);
         }
         _loc1_.right = 0;
         if(!_loc2_)
         {
            _loc1_.lineId = 4;
            if(!_loc2_)
            {
               §§goto(addr52);
            }
            §§goto(addr84);
         }
         §§goto(addr74);
      }
      
      private function _BoosterpackDataGrid_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 150;
            if(_loc3_ || _loc2_)
            {
               _loc1_.width = 728;
               if(_loc2_)
               {
               }
               §§goto(addr73);
            }
         }
         _loc1_.mxmlContent = [this._BoosterpackDataGrid_List2_i(),this._BoosterpackDataGrid_UiInfolayerAlignmentLine2_i()];
         if(!(_loc2_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr73);
               }
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BoosterpackDataGrid_List2_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || _loc2_)
         {
            _loc1_.itemRenderer = this._BoosterpackDataGrid_ClassFactory2_c();
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 150;
               if(_loc3_)
               {
                  _loc1_.width = 728;
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               _loc1_.setStyle("skinClass",BoosterpackListSkin);
               if(_loc3_)
               {
                  _loc1_.id = "itemList";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                  }
                  addr96:
                  this.itemList = _loc1_;
                  if(_loc3_ || Boolean(this))
                  {
                     addr106:
                     BindingManager.executeBindings(this,"itemList",this.itemList);
                  }
               }
            }
            _loc1_.document = this;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr96);
            }
            §§goto(addr106);
         }
         return _loc1_;
      }
      
      private function _BoosterpackDataGrid_ClassFactory2_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!_loc3_)
         {
            _loc1_.generator = BoosterpackItemRenderer;
         }
         return _loc1_;
      }
      
      private function _BoosterpackDataGrid_UiInfolayerAlignmentLine2_i() : UiInfolayerAlignmentLine
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:UiInfolayerAlignmentLine = new UiInfolayerAlignmentLine();
         if(_loc3_ || _loc3_)
         {
            _loc1_.left = 0;
            if(!_loc2_)
            {
               _loc1_.top = 0;
               if(_loc3_ || _loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc3_)
                  {
                     _loc1_.lineId = 5;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.id = "uiInfolayerAlignmentLine2";
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                     addr99:
                     this.uiInfolayerAlignmentLine2 = _loc1_;
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr115);
         }
         BindingManager.executeBindings(this,"uiInfolayerAlignmentLine2",this.uiInfolayerAlignmentLine2);
         addr115:
         return _loc1_;
      }
      
      private function _BoosterpackDataGrid_FeatureLockedScreen1_i() : FeatureLockedScreen
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FeatureLockedScreen = new FeatureLockedScreen();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.visible = false;
                  if(_loc2_)
                  {
                     _loc1_.top = -10;
                     if(!_loc3_)
                     {
                        _loc1_.includeInLayout = false;
                        if(_loc3_ && Boolean(_loc1_))
                        {
                        }
                        addr76:
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc3_)
                           {
                              _loc1_.document = this;
                              if(_loc3_ && Boolean(this))
                              {
                              }
                           }
                        }
                     }
                  }
               }
               addr103:
               this.lockedScreen = _loc1_;
               if(_loc2_ || _loc3_)
               {
                  BindingManager.executeBindings(this,"lockedScreen",this.lockedScreen);
               }
            }
            return _loc1_;
         }
         _loc1_.id = "lockedScreen";
         if(!_loc3_)
         {
            §§goto(addr76);
         }
         §§goto(addr103);
      }
      
      public function ___BoosterpackDataGrid_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.handleCreationComplete();
         }
      }
      
      private function _BoosterpackDataGrid_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc3_ && _loc1_))
         {
            §§pop().§§slot[1] = [];
            if(!_loc3_)
            {
               §§push(§§newactivation());
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§pop().§§slot[1]);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(0);
                     if(_loc2_ || Boolean(this))
                     {
                        §§pop()[§§pop()] = new Binding(this,function():uint
                        {
                           return UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                        },null,"uiInfolayerAlignmentLine.alignment");
                        if(_loc2_ || _loc3_)
                        {
                           §§push(§§newactivation());
                           if(_loc2_ || _loc1_)
                           {
                              §§push(§§pop().§§slot[1]);
                              if(!(_loc3_ && _loc2_))
                              {
                                 §§push(1);
                              }
                           }
                        }
                     }
                     §§pop()[§§pop()] = new Binding(this,function():uint
                     {
                        return UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                     },null,"uiInfolayerAlignmentLine2.alignment");
                  }
                  §§goto(addr108);
               }
            }
            §§push(§§newactivation());
         }
         addr108:
         §§pop().§§slot[1];
         return §§pop();
      }
      
      [Bindable(event="propertyChange")]
      public function get flavorText() : LocaLabel
      {
         return this._1684755691flavorText;
      }
      
      public function set flavorText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1684755691flavorText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1684755691flavorText = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavorText",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get itemList() : List
      {
         return this._1177280081itemList;
      }
      
      public function set itemList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1177280081itemList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1177280081itemList = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemList",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get lockedScreen() : FeatureLockedScreen
      {
         return this._2016210966lockedScreen;
      }
      
      public function set lockedScreen(param1:FeatureLockedScreen) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2016210966lockedScreen;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._2016210966lockedScreen = param1;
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"lockedScreen",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get sublevelItemList() : List
      {
         return this._1583055797sublevelItemList;
      }
      
      public function set sublevelItemList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1583055797sublevelItemList;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1583055797sublevelItemList = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"sublevelItemList",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine() : UiInfolayerAlignmentLine
      {
         return this._1218573432uiInfolayerAlignmentLine;
      }
      
      public function set uiInfolayerAlignmentLine(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1218573432uiInfolayerAlignmentLine;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1218573432uiInfolayerAlignmentLine = param1;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get uiInfolayerAlignmentLine2() : UiInfolayerAlignmentLine
      {
         return this._878929322uiInfolayerAlignmentLine2;
      }
      
      public function set uiInfolayerAlignmentLine2(param1:UiInfolayerAlignmentLine) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._878929322uiInfolayerAlignmentLine2;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._878929322uiInfolayerAlignmentLine2 = param1;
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"uiInfolayerAlignmentLine2",_loc2_,param1));
         addr68:
      }
   }
}

