package net.bigpoint.cityrama.view.emergencyBook.ui.skins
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
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.core.mx_internal;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.PagingItemRenderer;
   import net.bigpoint.cityrama.view.common.skins.PagingListSkin;
   import net.bigpoint.cityrama.view.emergencyBook.ui.components.EmergencyDataGridComponent;
   import spark.components.DataGroup;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.ToggleButton;
   import spark.components.VGroup;
   import spark.layouts.VerticalLayout;
   import spark.skins.SparkSkin;
   
   use namespace mx_internal;
   
   public class EmergencyDataGridSkin extends SparkSkin implements IBindingClient, IStateClient2
   {
      private static var _watcherSetupUtil:IWatcherSetupUtil2;
      
      private var _742810227badgeSortButton:ToggleButton;
      
      private var _385593099dataGroup:DataGroup;
      
      private var _505663145listLeftButton:DynamicImageButton;
      
      private var _1541462256listRightButton:DynamicImageButton;
      
      private var _1590968485nameSortButton:ToggleButton;
      
      private var _1337706616operationCountSortButton:ToggleButton;
      
      private var _1708347080pagingLabel:LocaLabel;
      
      private var _1302042186pagingList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      mx_internal var _bindings:Array;
      
      mx_internal var _watchers:Array;
      
      mx_internal var _bindingsByDestination:Object;
      
      mx_internal var _bindingsBeginWithWord:Object;
      
      private var _213507019hostComponent:EmergencyDataGridComponent;
      
      public function EmergencyDataGridSkin()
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
               if(_loc3_)
               {
                  §§push(§§newactivation());
                  if(_loc3_)
                  {
                     §§push(null);
                     if(!_loc4_)
                     {
                        §§pop().§§slot[3] = §§pop();
                        if(_loc3_)
                        {
                           addr135:
                           §§push(§§newactivation());
                           if(_loc3_ || _loc1_)
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[2] = [];
                           if(_loc3_ || _loc1_)
                           {
                              addr145:
                              §§push(§§newactivation());
                              if(_loc3_ || Boolean(this))
                              {
                                 addr153:
                                 §§pop().§§slot[3] = this;
                                 if(!(_loc4_ && _loc1_))
                                 {
                                    addr163:
                                    if(_watcherSetupUtil == null)
                                    {
                                       if(_loc3_)
                                       {
                                          §§push(§§newactivation());
                                          if(_loc3_ || _loc1_)
                                          {
                                          }
                                          addr198:
                                          §§pop().§§slot[5]["init"](null);
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                    }
                                    _watcherSetupUtil.setup(this,function(param1:String):*
                                    {
                                       return target[param1];
                                    },function(param1:String):*
                                    {
                                       return EmergencyDataGridSkin[param1];
                                    },bindings,watchers);
                                    if(!(_loc4_ && _loc1_))
                                    {
                                       addr226:
                                       mx_internal::_bindings = mx_internal::_bindings.concat(bindings);
                                       if(!(_loc4_ && _loc2_))
                                       {
                                          addr248:
                                          mx_internal::_watchers = mx_internal::_watchers.concat(watchers);
                                          if(_loc4_ && _loc3_)
                                          {
                                          }
                                       }
                                       addr282:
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
                                    addr277:
                                    this.currentState = "normal";
                                    if(_loc3_)
                                    {
                                       §§goto(addr282);
                                    }
                                 }
                                 this.mxmlContent = [this._EmergencyDataGridSkin_VGroup1_c()];
                                 if(!_loc4_)
                                 {
                                    §§goto(addr277);
                                 }
                                 §§goto(addr282);
                              }
                           }
                           i = 0;
                        }
                        addr55:
                        this.mx_internal::_bindings = [];
                        if(_loc3_ || _loc1_)
                        {
                           addr65:
                           this.mx_internal::_watchers = [];
                           if(_loc3_)
                           {
                              this.mx_internal::_bindingsByDestination = {};
                              if(!_loc4_)
                              {
                                 this.mx_internal::_bindingsBeginWithWord = {};
                                 if(_loc3_ || _loc1_)
                                 {
                                    super();
                                    if(_loc4_ && _loc1_)
                                    {
                                    }
                                    addr108:
                                    §§push(§§newactivation());
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       §§pop().§§slot[1] = this._EmergencyDataGridSkin_bindingsSetup();
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          §§push(§§newactivation());
                                          if(!(_loc4_ && _loc1_))
                                          {
                                             §§goto(addr135);
                                          }
                                          §§goto(addr153);
                                       }
                                       §§goto(addr248);
                                    }
                                 }
                                 §§goto(addr282);
                              }
                              mx_internal::_document = this;
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§goto(addr108);
                              }
                              §§goto(addr163);
                           }
                           §§goto(addr135);
                        }
                        §§goto(addr145);
                     }
                  }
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
                              if(!_loc3_)
                              {
                                 continue loop0;
                              }
                              §§push(§§newactivation());
                              if(_loc4_ && _loc2_)
                              {
                                 continue loop1;
                              }
                              §§push(§§pop().§§slot[4]);
                              if(_loc4_ && _loc2_)
                              {
                                 break;
                              }
                              §§push(uint(§§pop() + 1));
                              if(_loc4_)
                              {
                                 break;
                              }
                              §§push(§§newactivation());
                              if(_loc4_ && _loc2_)
                              {
                                 continue;
                              }
                              §§pop().§§slot[4] = §§pop();
                              if(!(_loc4_ && _loc2_))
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
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr55);
            }
            §§goto(addr65);
         }
         §§pop().§§slot[5] = getDefinitionByName("_net_bigpoint_cityrama_view_emergencyBook_ui_skins_EmergencyDataGridSkinWatcherSetupUtil");
         if(_loc3_)
         {
            §§push(§§newactivation());
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr198);
            }
            §§goto(addr135);
         }
         §§goto(addr226);
      }
      
      public static function set watcherSetupUtil(param1:IWatcherSetupUtil2) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            EmergencyDataGridSkin._watcherSetupUtil = param1;
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr46);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_)
            {
               return;
            }
         }
         addr46:
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.commitProperties();
         }
      }
      
      private function _EmergencyDataGridSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr84);
            }
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               _loc1_.mxmlContent = [this._EmergencyDataGridSkin_HGroup1_c(),this._EmergencyDataGridSkin_List1_i(),this._EmergencyDataGridSkin_LocaLabel1_i()];
               addr66:
               if(!_loc3_)
               {
                  §§goto(addr84);
               }
            }
            _loc1_.gap = 0;
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr66);
            }
         }
         _loc1_.document = this;
         addr84:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_HGroup1_c() : HGroup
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
               §§goto(addr75);
            }
            §§goto(addr59);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(_loc1_))
            {
               addr59:
               _loc1_.mxmlContent = [this._EmergencyDataGridSkin_Group1_c(),this._EmergencyDataGridSkin_VGroup2_c(),this._EmergencyDataGridSkin_Group2_c()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr75);
                     }
                  }
               }
               §§goto(addr75);
            }
         }
         addr75:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 38;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._EmergencyDataGridSkin_DynamicImageButton1_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr64);
         }
         _loc1_.document = this;
         addr64:
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_)
         {
            _loc1_.styleName = "listLeft";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr89);
         }
         _loc1_.verticalCenter = 0;
         if(_loc3_ || _loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "listLeftButton";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr89);
               }
               §§goto(addr99);
            }
            §§goto(addr89);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr89:
            this.listLeftButton = _loc1_;
            if(_loc3_ || _loc2_)
            {
               addr99:
               BindingManager.executeBindings(this,"listLeftButton",this.listLeftButton);
            }
            return _loc1_;
         }
         §§goto(addr99);
      }
      
      private function _EmergencyDataGridSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               addr58:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.mxmlContent = [this._EmergencyDataGridSkin_HGroup2_c(),this._EmergencyDataGridSkin_DataGroup1_i()];
            if(_loc3_)
            {
               §§goto(addr58);
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc3_)
               {
                  _loc1_.horizontalAlign = "left";
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               _loc1_.mxmlContent = [this._EmergencyDataGridSkin_ToggleButton1_i(),this._EmergencyDataGridSkin_ToggleButton2_i(),this._EmergencyDataGridSkin_ToggleButton3_i()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_ToggleButton1_i() : ToggleButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ToggleButton = new ToggleButton();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "badgeSort";
            if(_loc2_ || _loc3_)
            {
               _loc1_.id = "badgeSortButton";
               if(_loc2_ || Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr94);
               }
            }
            this.badgeSortButton = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr94);
         }
         BindingManager.executeBindings(this,"badgeSortButton",this.badgeSortButton);
         addr94:
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_ToggleButton2_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(_loc3_)
         {
            _loc1_.styleName = "nameSort";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.id = "nameSortButton";
                  if(_loc3_)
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
                     }
                  }
                  §§goto(addr75);
               }
               this.nameSortButton = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr75);
            }
         }
         BindingManager.executeBindings(this,"nameSortButton",this.nameSortButton);
         addr75:
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_ToggleButton3_i() : ToggleButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ToggleButton = new ToggleButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "operationCountSort";
            if(_loc3_)
            {
            }
            §§goto(addr57);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.id = "operationCountSortButton";
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr57);
            }
            §§goto(addr89);
         }
         addr57:
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr95);
            }
            §§goto(addr89);
         }
         this.operationCountSortButton = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            addr89:
            BindingManager.executeBindings(this,"operationCountSortButton",this.operationCountSortButton);
            §§goto(addr95);
         }
         addr95:
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.layout = this._EmergencyDataGridSkin_VerticalLayout1_c();
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               addr68:
               _loc1_.document = this;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr85:
                  this.dataGroup = _loc1_;
                  if(_loc3_ || _loc3_)
                  {
                     BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
                  }
               }
            }
            _loc1_.id = "dataGroup";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr85);
            }
            §§goto(addr68);
         }
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_VerticalLayout1_c() : VerticalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(_loc3_)
         {
            _loc1_.clipAndEnableScrolling = true;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.requestedMaxRowCount = 4;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr62);
            }
         }
         _loc1_.requestedRowCount = 4;
         if(_loc3_)
         {
            _loc1_.gap = -2;
         }
         addr62:
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 38;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._EmergencyDataGridSkin_DynamicImageButton2_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr52);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr52:
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc3_)
         {
            _loc1_.styleName = "listRight";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.verticalCenter = 0;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr98);
               }
               §§goto(addr61);
            }
            _loc1_.id = "listRightButton";
            if(!(_loc3_ && _loc3_))
            {
               addr61:
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr98);
               }
               this.listRightButton = _loc1_;
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr61);
         }
         addr98:
         BindingManager.executeBindings(this,"listRightButton",this.listRightButton);
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!_loc2_)
         {
            _loc1_.itemRenderer = this._EmergencyDataGridSkin_ClassFactory1_c();
            if(!_loc2_)
            {
               _loc1_.includeInLayout = false;
               if(!_loc2_)
               {
                  _loc1_.visible = false;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  _loc1_.id = "pagingList";
                  if(!_loc2_)
                  {
                     addr64:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           addr69:
                           _loc1_.document = this;
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  addr96:
                  BindingManager.executeBindings(this,"pagingList",this.pagingList);
               }
               this.pagingList = _loc1_;
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§goto(addr96);
               }
            }
            return _loc1_;
         }
         _loc1_.horizontalCenter = 0;
         if(_loc3_ || Boolean(this))
         {
            _loc1_.setStyle("skinClass",PagingListSkin);
            if(!_loc2_)
            {
               §§goto(addr59);
            }
            §§goto(addr64);
         }
         §§goto(addr69);
      }
      
      private function _EmergencyDataGridSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_ || _loc3_)
         {
            _loc1_.generator = PagingItemRenderer;
         }
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "pagingTextNormal";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.bottom = 0;
                  if(_loc3_)
                  {
                     _loc1_.id = "pagingLabel";
                     if(_loc2_)
                     {
                     }
                     addr69:
                     _loc1_.document = this;
                     if(_loc3_ || _loc3_)
                     {
                        addr79:
                        this.pagingLabel = _loc1_;
                        if(_loc2_)
                        {
                        }
                     }
                     BindingManager.executeBindings(this,"pagingLabel",this.pagingLabel);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
            §§goto(addr79);
         }
         return _loc1_;
      }
      
      private function _EmergencyDataGridSkin_bindingsSetup() : Array
      {
         var result:Array;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(§§newactivation());
         if(_loc3_)
         {
            §§pop().§§slot[1] = [];
            if(_loc3_)
            {
               §§push(§§newactivation());
               if(_loc3_)
               {
               }
               addr61:
               return §§pop().§§slot[1];
               addr60:
            }
            addr59:
            §§goto(addr60);
            §§push(§§newactivation());
         }
         §§push(§§pop().§§slot[1]);
         if(_loc3_ || _loc2_)
         {
            §§pop()[0] = new Binding(this,function():Number
            {
               return dataGroup.width;
            },null,"pagingList.width");
            §§goto(addr59);
         }
         §§goto(addr61);
      }
      
      [Bindable(event="propertyChange")]
      public function get badgeSortButton() : ToggleButton
      {
         return this._742810227badgeSortButton;
      }
      
      public function set badgeSortButton(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._742810227badgeSortButton;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"badgeSortButton",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._742810227badgeSortButton = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr62:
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
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._385593099dataGroup = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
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
      public function get listLeftButton() : DynamicImageButton
      {
         return this._505663145listLeftButton;
      }
      
      public function set listLeftButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._505663145listLeftButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._505663145listLeftButton = param1;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"listLeftButton",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get listRightButton() : DynamicImageButton
      {
         return this._1541462256listRightButton;
      }
      
      public function set listRightButton(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1541462256listRightButton;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1541462256listRightButton = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"listRightButton",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get nameSortButton() : ToggleButton
      {
         return this._1590968485nameSortButton;
      }
      
      public function set nameSortButton(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1590968485nameSortButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1590968485nameSortButton = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"nameSortButton",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get operationCountSortButton() : ToggleButton
      {
         return this._1337706616operationCountSortButton;
      }
      
      public function set operationCountSortButton(param1:ToggleButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1337706616operationCountSortButton;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1337706616operationCountSortButton = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"operationCountSortButton",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get pagingLabel() : LocaLabel
      {
         return this._1708347080pagingLabel;
      }
      
      public function set pagingLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1708347080pagingLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1708347080pagingLabel = param1;
                  if(_loc4_ && Boolean(_loc2_))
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pagingLabel",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get pagingList() : List
      {
         return this._1302042186pagingList;
      }
      
      public function set pagingList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1302042186pagingList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1302042186pagingList = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pagingList",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : EmergencyDataGridComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:EmergencyDataGridComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(param1))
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
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr67:
      }
   }
}

