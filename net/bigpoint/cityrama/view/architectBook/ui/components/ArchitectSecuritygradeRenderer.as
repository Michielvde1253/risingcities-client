package net.bigpoint.cityrama.view.architectBook.ui.components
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
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintSecuritygradeVO;
   import net.bigpoint.cityrama.model.infrastructure.vo.SecurityStatusVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.departmentBook.ui.components.SecurityGradeComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.components.supportClasses.ItemRenderer;
   
   public class ArchitectSecuritygradeRenderer extends ItemRenderer implements IStateClient2
   {
      private var _453556521departmentImage:BriskImageDynaLib;
      
      private var _1043845478securityGrade1:SecurityGradeComponent;
      
      private var _1043845477securityGrade2:SecurityGradeComponent;
      
      private var _1043845476securityGrade3:SecurityGradeComponent;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private const MAX_VALID_GRADES:int = 3;
      
      private var _data:BlueprintSecuritygradeVO;
      
      private var _dataIsDirty:Boolean;
      
      public function ArchitectSecuritygradeRenderer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr61);
            }
         }
         this.autoDrawBackground = false;
         if(_loc2_ || Boolean(this))
         {
            addr61:
            this.minWidth = 110;
            if(_loc2_ || Boolean(this))
            {
               addr71:
               this.mxmlContent = [this._ArchitectSecuritygradeRenderer_VGroup1_c()];
               if(_loc2_ || Boolean(this))
               {
                  this.currentState = "normal";
                  if(_loc1_ && _loc2_)
                  {
                  }
                  §§goto(addr124);
               }
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"hovered",
               "overrides":[]
            }),new State({
               "name":"selected",
               "overrides":[]
            })];
            addr124:
            return;
         }
         §§goto(addr71);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super.initialize();
         }
      }
      
      override public function set data(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.data = param1;
            if(_loc2_)
            {
               if(!RandomUtilities.isEqual(param1,this._data))
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            this._data = param1 as BlueprintSecuritygradeVO;
            if(_loc2_ || Boolean(this))
            {
               this._dataIsDirty = true;
               if(_loc3_ && Boolean(param1))
               {
               }
            }
            invalidateProperties();
         }
      }
      
      private function getGradeComponentByLevel(param1:int) : SecurityGradeComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this);
            §§push("securityGrade");
            if(!(_loc3_ && Boolean(param1)))
            {
               §§push(§§pop() + param1);
            }
            if(§§pop().hasOwnProperty(§§pop()))
            {
               if(_loc2_ || _loc2_)
               {
                  §§push(this);
                  §§push("securityGrade");
                  if(_loc2_ || _loc2_)
                  {
                     §§push(§§pop() + param1);
                  }
                  return §§pop()[§§pop()] as SecurityGradeComponent;
               }
            }
         }
         return null;
      }
      
      override protected function commitProperties() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:int = 0;
         var _loc2_:SecurityGradeComponent = null;
         var _loc3_:SecurityStatusVo = null;
         if(_loc6_)
         {
            super.commitProperties();
            if(!_loc5_)
            {
               if(this._dataIsDirty)
               {
                  addr82:
                  if(!_loc5_)
                  {
                     this._dataIsDirty = false;
                     if(!_loc5_)
                     {
                        this.securityGrade1.visible = this.securityGrade1.includeInLayout = false;
                        if(!_loc5_)
                        {
                           this.securityGrade2.visible = this.securityGrade2.includeInLayout = false;
                           if(_loc5_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     addr118:
                     §§push(this.departmentImage);
                     if(_loc6_)
                     {
                        §§push(this._data);
                        if(_loc6_)
                        {
                           addr126:
                           §§push(§§pop().departmentVisualSWFName);
                           if(_loc6_ || Boolean(this))
                           {
                              §§pop().dynaSWFFileName = §§pop();
                              addr157:
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 addr142:
                                 §§push(this.departmentImage);
                              }
                              while(_loc1_ < this._data.gradeVoList.length)
                              {
                                 _loc3_ = this._data.gradeVoList[_loc1_];
                                 _loc2_ = this.getGradeComponentByLevel(_loc3_.level);
                                 if(_loc6_)
                                 {
                                    if(_loc2_)
                                    {
                                       if(_loc6_)
                                       {
                                       }
                                    }
                                    addr211:
                                    _loc1_++;
                                    continue;
                                 }
                                 _loc2_.visible = _loc2_.includeInLayout = true;
                                 if(!(_loc5_ && Boolean(_loc2_)))
                                 {
                                    _loc2_.data = _loc3_;
                                    if(!(_loc6_ || Boolean(_loc3_)))
                                    {
                                       continue;
                                    }
                                 }
                                 §§goto(addr211);
                              }
                           }
                           addr147:
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc5_ && Boolean(_loc1_))
                           {
                           }
                           §§goto(addr157);
                        }
                        addr146:
                        §§goto(addr147);
                        §§push(§§pop().departmentVisualSourceName);
                     }
                     §§goto(addr146);
                     §§push(this._data);
                  }
                  §§push(this.departmentImage);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§push(this._data);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§push(§§pop().departmentVisualLibName);
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§pop().dynaLibName = §§pop();
                           if(_loc6_)
                           {
                              §§goto(addr118);
                           }
                           §§goto(addr142);
                        }
                        §§goto(addr147);
                     }
                     §§goto(addr126);
                  }
                  §§goto(addr118);
               }
               return;
            }
            _loc1_ = 0;
            §§goto(addr157);
         }
         this.securityGrade3.visible = this.securityGrade3.includeInLayout = false;
         if(!_loc5_)
         {
            §§goto(addr82);
         }
         §§goto(addr157);
      }
      
      private function _ArchitectSecuritygradeRenderer_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.height = 130;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.top = 0;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.gap = 4;
                     if(_loc2_)
                     {
                        _loc1_.horizontalAlign = "center";
                        if(_loc3_)
                        {
                        }
                        addr90:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     _loc1_.mxmlContent = [this._ArchitectSecuritygradeRenderer_BriskImageDynaLib1_i(),this._ArchitectSecuritygradeRenderer_Group1_c(),this._ArchitectSecuritygradeRenderer_SecurityGradeComponent1_i(),this._ArchitectSecuritygradeRenderer_SecurityGradeComponent2_i(),this._ArchitectSecuritygradeRenderer_SecurityGradeComponent3_i(),this._ArchitectSecuritygradeRenderer_Group2_c()];
                     if(!_loc3_)
                     {
                        §§goto(addr90);
                     }
                  }
               }
               §§goto(addr98);
            }
         }
         _loc1_.document = this;
         addr98:
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeRenderer_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaLibName = "small_badges";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.dynaSWFFileName = "gui_ui_emergencyDepartmentsIcons";
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr104);
                  }
               }
            }
            §§goto(addr88);
         }
         _loc1_.id = "departmentImage";
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr66);
         }
         addr88:
         this.departmentImage = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            BindingManager.executeBindings(this,"departmentImage",this.departmentImage);
         }
         addr104:
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeRenderer_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeRenderer_SecurityGradeComponent1_i() : SecurityGradeComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SecurityGradeComponent = new SecurityGradeComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.styleName = "departmentArchitectSecurity";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.visible = false;
                     if(!_loc2_)
                     {
                        _loc1_.id = "securityGrade1";
                        if(!_loc2_)
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                           addr89:
                           this.securityGrade1 = _loc1_;
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               addr94:
               BindingManager.executeBindings(this,"securityGrade1",this.securityGrade1);
            }
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr89);
            }
            §§goto(addr94);
         }
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeRenderer_SecurityGradeComponent2_i() : SecurityGradeComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SecurityGradeComponent = new SecurityGradeComponent();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.styleName = "departmentArchitectSecurity";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.includeInLayout = false;
                  if(_loc3_)
                  {
                     _loc1_.visible = false;
                     if(_loc3_)
                     {
                        _loc1_.id = "securityGrade2";
                        if(!(_loc2_ && _loc2_))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        addr84:
                        this.securityGrade2 = _loc1_;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  BindingManager.executeBindings(this,"securityGrade2",this.securityGrade2);
               }
               §§goto(addr95);
            }
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr84);
         }
         addr95:
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeRenderer_SecurityGradeComponent3_i() : SecurityGradeComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SecurityGradeComponent = new SecurityGradeComponent();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.styleName = "departmentArchitectSecurity";
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
               this.securityGrade3 = _loc1_;
               if(!_loc3_)
               {
                  addr98:
                  BindingManager.executeBindings(this,"securityGrade3",this.securityGrade3);
               }
            }
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
               _loc1_.visible = false;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "securityGrade3";
                  if(_loc2_)
                  {
                     §§goto(addr66);
                  }
               }
               §§goto(addr66);
            }
            §§goto(addr98);
         }
         return _loc1_;
      }
      
      private function _ArchitectSecuritygradeRenderer_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get departmentImage() : BriskImageDynaLib
      {
         return this._453556521departmentImage;
      }
      
      public function set departmentImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._453556521departmentImage;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"departmentImage",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._453556521departmentImage = param1;
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr59);
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get securityGrade1() : SecurityGradeComponent
      {
         return this._1043845478securityGrade1;
      }
      
      public function set securityGrade1(param1:SecurityGradeComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1043845478securityGrade1;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1043845478securityGrade1 = param1;
                  if(_loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityGrade1",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get securityGrade2() : SecurityGradeComponent
      {
         return this._1043845477securityGrade2;
      }
      
      public function set securityGrade2(param1:SecurityGradeComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1043845477securityGrade2;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1043845477securityGrade2 = param1;
                  if(!(_loc3_ && Boolean(this)))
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityGrade2",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get securityGrade3() : SecurityGradeComponent
      {
         return this._1043845476securityGrade3;
      }
      
      public function set securityGrade3(param1:SecurityGradeComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1043845476securityGrade3;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1043845476securityGrade3 = param1;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(this))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityGrade3",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

