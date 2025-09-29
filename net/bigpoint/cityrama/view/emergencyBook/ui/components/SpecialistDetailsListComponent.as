package net.bigpoint.cityrama.view.emergencyBook.ui.components
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayCollection;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.EmergencyAssignListVo;
   import net.bigpoint.cityrama.model.emergencyLayer.vo.ProfessionalListInfoVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.HeaderComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class SpecialistDetailsListComponent extends Group
   {
      private var _1788676624dataGrid:EmergencyDataGridComponent;
      
      private var _1221270899header:HeaderComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var arrColl:ArrayCollection;
      
      private var _data:EmergencyAssignListVo;
      
      private var _dataIsDirty:Boolean = false;
      
      public function SpecialistDetailsListComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            super();
            if(_loc2_ || _loc2_)
            {
            }
            addr76:
            this.addEventListener("creationComplete",this.___SpecialistDetailsListComponent_Group1_creationComplete);
            §§goto(addr81);
         }
         mx_internal::_document = this;
         if(_loc2_ || _loc1_)
         {
            this.mxmlContent = [this._SpecialistDetailsListComponent_VGroup1_c(),this._SpecialistDetailsListComponent_BriskImageDynaLib1_c(),this._SpecialistDetailsListComponent_BriskImageDynaLib2_c(),this._SpecialistDetailsListComponent_BriskImageDynaLib3_c()];
            if(_loc2_ || _loc2_)
            {
            }
            addr81:
            return;
         }
         §§goto(addr76);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr61);
            }
            return;
         }
         this.__moduleFactoryInitialized = true;
         addr61:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:EmergencyAssignListVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._data = param1;
                  if(!(_loc3_ && _loc2_))
                  {
                     this._dataIsDirty = true;
                     if(!_loc3_)
                     {
                        invalidateProperties();
                     }
                  }
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:ArrayCollection = null;
         var _loc3_:ProfessionalListInfoVo = null;
         if(_loc6_)
         {
            super.commitProperties();
            if(!(_loc7_ && Boolean(this)))
            {
               if(this._dataIsDirty)
               {
                  if(_loc6_)
                  {
                     this._dataIsDirty = false;
                     if(_loc7_ && Boolean(_loc1_))
                     {
                     }
                     addr49:
                     _loc2_ = new ArrayCollection();
                     for each(_loc3_ in this._data.professionalList)
                     {
                        if(_loc6_)
                        {
                           _loc3_.requiredDepartment = this._data.requiredSlotDepartment;
                           if(_loc6_)
                           {
                              _loc3_.requiredSpecialisationRank = this._data.requiredSlotSpecialisationRank;
                              if(!_loc6_)
                              {
                                 continue;
                              }
                              _loc3_.requiredSpecialisationId = this._data.requiredSlotSpecialisationId;
                              if(!(_loc6_ || Boolean(_loc2_)))
                              {
                                 continue;
                              }
                           }
                           §§push(_loc1_);
                           if(_loc6_)
                           {
                              addr148:
                              §§push(0);
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 §§push(§§pop() < §§pop());
                                 if(!(_loc7_ && Boolean(this)))
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc7_ && Boolean(this)))
                                       {
                                          §§pop();
                                          if(_loc7_ && Boolean(_loc1_))
                                          {
                                             continue;
                                          }
                                          §§push(_loc3_.operationsLeft);
                                          if(_loc7_ && Boolean(_loc2_))
                                          {
                                          }
                                          addr161:
                                          _loc1_ = §§pop();
                                          if(_loc7_ && Boolean(_loc2_))
                                          {
                                             continue;
                                          }
                                       }
                                    }
                                 }
                                 addr149:
                                 if(§§pop())
                                 {
                                    if(_loc6_ || Boolean(_loc2_))
                                    {
                                       §§goto(addr161);
                                       §§push(int(_loc2_.source.length));
                                    }
                                 }
                              }
                              §§goto(addr149);
                              §§push(§§pop() > §§pop());
                           }
                           §§goto(addr148);
                           §§push(0);
                        }
                        _loc2_.addItem(_loc3_);
                     }
                     if(_loc6_ || Boolean(_loc1_))
                     {
                        §§push(this.dataGrid);
                        if(_loc6_)
                        {
                           §§pop().dataProvider = _loc2_;
                           if(_loc6_)
                           {
                           }
                        }
                        addr200:
                        §§pop().preselectedIndex = _loc1_;
                     }
                     §§goto(addr200);
                     §§push(this.dataGrid);
                  }
               }
               return;
            }
         }
         _loc1_ = -1;
         §§goto(addr49);
      }
      
      private function handleCreationComplete() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.header);
            if(_loc1_ || Boolean(this))
            {
               §§push(ResourceManager.getInstance());
               §§push("rcl.emergencybook.layer");
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr62);
               }
               §§push("rcl.emergencybook.layer.specialistDetails");
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop() + "");
               }
               §§goto(addr62);
            }
            §§goto(addr73);
         }
         addr73:
         §§pop().labelDisplay.styleName = "StatusBarStyleright";
         addr62:
         §§push("");
         if(_loc1_)
         {
            §§push(§§pop() + §§pop());
         }
         §§pop().label = §§pop().getString(§§pop(),§§pop());
         if(_loc2_ && _loc1_)
         {
         }
         this.header;
      }
      
      public function get data() : EmergencyAssignListVo
      {
         return this._data;
      }
      
      private function _SpecialistDetailsListComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
            }
            _loc1_.mxmlContent = [this._SpecialistDetailsListComponent_HeaderComponent1_i(),this._SpecialistDetailsListComponent_EmergencyDataGridComponent1_i()];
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
         return _loc1_;
      }
      
      private function _SpecialistDetailsListComponent_HeaderComponent1_i() : HeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HeaderComponent = new HeaderComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.label = "";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.height = 31;
                  if(!_loc3_)
                  {
                     _loc1_.id = "header";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                           addr88:
                           BindingManager.executeBindings(this,"header",this.header);
                        }
                     }
                  }
               }
               §§goto(addr94);
            }
            §§goto(addr83);
         }
         _loc1_.document = this;
         if(!(_loc3_ && _loc2_))
         {
            addr83:
            this.header = _loc1_;
            if(!_loc3_)
            {
               §§goto(addr88);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr88);
      }
      
      private function _SpecialistDetailsListComponent_EmergencyDataGridComponent1_i() : EmergencyDataGridComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:EmergencyDataGridComponent = new EmergencyDataGridComponent();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.itemRenderer = this._SpecialistDetailsListComponent_ClassFactory1_c();
                  if(!_loc2_)
                  {
                     _loc1_.id = "dataGrid";
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
                  addr75:
                  this.dataGrid = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.document = this;
               if(_loc3_)
               {
                  §§goto(addr75);
               }
            }
            BindingManager.executeBindings(this,"dataGrid",this.dataGrid);
         }
         return _loc1_;
      }
      
      private function _SpecialistDetailsListComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = DataGridItemRenderer;
         }
         return _loc1_;
      }
      
      private function _SpecialistDetailsListComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_residentialPopup";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr62:
               _loc1_.width = 420;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.dynaBmpSourceName = "head_line_long";
                  if(!_loc2_)
                  {
                     addr84:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
            _loc1_.top = 70;
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr62);
            }
            §§goto(addr84);
         }
         return _loc1_;
      }
      
      private function _SpecialistDetailsListComponent_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "good_divider";
               if(_loc2_)
               {
                  _loc1_.height = 158;
                  if(!_loc3_)
                  {
                     _loc1_.left = 110;
                     if(_loc2_)
                     {
                        _loc1_.top = 43;
                        if(_loc2_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr73);
            }
         }
         addr73:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _SpecialistDetailsListComponent_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "good_divider";
               if(_loc2_)
               {
                  _loc1_.height = 158;
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr76);
               }
               _loc1_.left = 285;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.top = 43;
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr76);
            }
         }
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      public function ___SpecialistDetailsListComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleCreationComplete();
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGrid() : EmergencyDataGridComponent
      {
         return this._1788676624dataGrid;
      }
      
      public function set dataGrid(param1:EmergencyDataGridComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1788676624dataGrid;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     addr70:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGrid",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1788676624dataGrid = param1;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            §§goto(addr59);
         }
         §§goto(addr70);
      }
      
      [Bindable(event="propertyChange")]
      public function get header() : HeaderComponent
      {
         return this._1221270899header;
      }
      
      public function set header(param1:HeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1221270899header;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1221270899header = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"header",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

