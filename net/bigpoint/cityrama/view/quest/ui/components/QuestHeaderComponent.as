package net.bigpoint.cityrama.view.quest.ui.components
{
   import flash.geom.Point;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.model.detailViews.QuestGUIProxy;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestDetailViewVo;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class QuestHeaderComponent extends Group implements IStateClient2
   {
      private var _1977519450headerText:LocaLabel;
      
      private var _1340618197prefixIcon:BriskImageDynaLib;
      
      private var _1783199621questIcon:BriskImageDynaLib;
      
      private var _1059785390textGroup:HGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _dataIsDirty:Boolean = false;
      
      private var _data:QuestDetailViewVo;
      
      private const PREFIX_PRODUCTION_OFFSET:Point;
      
      private const PREFIX_SELLING_OFFSET:Point;
      
      public function QuestHeaderComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this.PREFIX_PRODUCTION_OFFSET = new Point(24,-2.5);
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr113);
         }
         this.PREFIX_SELLING_OFFSET = new Point(30,0);
         if(_loc2_ || _loc2_)
         {
            super();
            if(_loc2_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ || Boolean(this))
               {
                  this.percentWidth = 100;
                  if(_loc1_ && _loc1_)
                  {
                  }
               }
               §§goto(addr96);
            }
            §§goto(addr87);
         }
         this.percentHeight = 100;
         if(!_loc1_)
         {
            addr87:
            this.mxmlContent = [this._QuestHeaderComponent_BlueBarComponent1_c(),this._QuestHeaderComponent_VGroup1_c()];
            if(!_loc1_)
            {
               addr96:
               this.currentState = "normal";
               if(_loc2_ || Boolean(this))
               {
               }
            }
            §§goto(addr113);
         }
         addr113:
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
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
            §§goto(addr44);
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
            this.__moduleFactoryInitialized = true;
         }
         addr44:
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
      
      public function set data(param1:QuestDetailViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && _loc3_))
               {
                  this._data = param1;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr63:
                  invalidateProperties();
               }
            }
            §§goto(addr65);
         }
         this._dataIsDirty = true;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr63);
         }
         addr65:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               §§push(this._dataIsDirty);
               if(_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                        this._dataIsDirty = false;
                        addr213:
                        if(_loc1_ || _loc1_)
                        {
                           §§push(this.prefixIcon);
                           if(!_loc2_)
                           {
                              §§push(false);
                              if(_loc1_)
                              {
                                 §§pop().visible = §§pop();
                                 if(!_loc2_)
                                 {
                                    this.headerText.text = this._data.questHeader;
                                    if(_loc2_ && Boolean(this))
                                    {
                                    }
                                    addr321:
                                    §§push(this.prefixIcon);
                                    if(!_loc2_)
                                    {
                                       addr325:
                                       §§push(this.questIcon);
                                       if(!_loc2_)
                                       {
                                          addr329:
                                          §§pop().top = §§pop().top + this.PREFIX_PRODUCTION_OFFSET.y;
                                          if(!(_loc2_ && _loc1_))
                                          {
                                             addr342:
                                          }
                                       }
                                       else
                                       {
                                          addr363:
                                          §§pop().left = §§pop().left + this.PREFIX_SELLING_OFFSET.x;
                                          if(!(_loc2_ && _loc2_))
                                          {
                                             addr378:
                                             §§push(this.prefixIcon);
                                             §§push(this.questIcon);
                                          }
                                       }
                                    }
                                    else
                                    {
                                       addr352:
                                       §§push(this.questIcon);
                                       if(_loc1_)
                                       {
                                          §§goto(addr363);
                                       }
                                    }
                                    §§pop().top = §§pop().top + this.PREFIX_SELLING_OFFSET.y;
                                 }
                                 addr251:
                                 addr253:
                                 addr265:
                                 §§push(this.questIcon);
                                 §§push("small_");
                                 if(_loc1_ || Boolean(this))
                                 {
                                    addr261:
                                    §§push(§§pop() + this._data.targetGoodGfxId);
                                 }
                                 §§pop().dynaBmpSourceName = §§pop();
                                 if(_loc2_)
                                 {
                                 }
                                 if(this._data.questGfxId == QuestGUIProxy.GFXID_PRODUCTION_TASK)
                                 {
                                    if(!_loc2_)
                                    {
                                       addr300:
                                       §§push(this.prefixIcon);
                                       if(!_loc2_)
                                       {
                                          §§push(this.questIcon);
                                          if(_loc1_)
                                          {
                                             §§pop().left = §§pop().left + this.PREFIX_PRODUCTION_OFFSET.x;
                                             if(_loc1_ || _loc2_)
                                             {
                                                §§goto(addr321);
                                             }
                                          }
                                          §§goto(addr329);
                                       }
                                       §§goto(addr352);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this.prefixIcon);
                                    if(_loc1_ || Boolean(this))
                                    {
                                       §§goto(addr352);
                                    }
                                 }
                                 §§goto(addr378);
                              }
                              addr223:
                              §§pop().visible = §§pop();
                              if(!(_loc2_ && _loc2_))
                              {
                                 addr231:
                                 §§push(this.questIcon);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§push("gui_popups_smallGoodIcons");
                                    if(!_loc2_)
                                    {
                                       §§pop().dynaLibName = §§pop();
                                       if(_loc1_ || _loc2_)
                                       {
                                          §§goto(addr251);
                                       }
                                       §§goto(addr300);
                                    }
                                    §§goto(addr261);
                                 }
                                 §§goto(addr253);
                              }
                           }
                           addr222:
                           §§goto(addr223);
                           §§push(true);
                        }
                        §§push(this.prefixIcon);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§goto(addr222);
                        }
                        §§push("quest");
                        if(!_loc2_)
                        {
                           §§push(§§pop() + this._data.questGfxId);
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                        if(!(_loc2_ && _loc2_))
                        {
                           §§goto(addr251);
                        }
                        §§goto(addr342);
                     }
                     addr100:
                     §§push(this._data);
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(§§pop().targetGoodGfxId);
                        if(!_loc2_)
                        {
                           §§push(0);
                           if(!_loc2_)
                           {
                              §§push(§§pop() == §§pop());
                              if(!_loc2_)
                              {
                                 §§push(!§§pop());
                                 if(!(_loc2_ && _loc1_))
                                 {
                                    §§push(§§pop());
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc2_)
                                          {
                                          }
                                       }
                                       addr210:
                                       if(§§pop())
                                       {
                                          if(!_loc2_)
                                          {
                                             §§goto(addr213);
                                          }
                                          §§goto(addr342);
                                       }
                                    }
                                    addr160:
                                    if(!§§pop())
                                    {
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          addr168:
                                          §§pop();
                                          if(_loc1_ || Boolean(this))
                                          {
                                             §§push(this._data);
                                             if(_loc1_ || _loc1_)
                                             {
                                             }
                                          }
                                          §§goto(addr251);
                                       }
                                    }
                                    §§goto(addr210);
                                 }
                              }
                              §§pop();
                              if(_loc1_)
                              {
                                 §§push(this._data);
                                 if(!_loc2_)
                                 {
                                    §§push(§§pop().questGfxId);
                                    if(_loc1_ || Boolean(this))
                                    {
                                    }
                                    addr200:
                                    §§push(QuestGUIProxy.GFXID_SELLING_TASK);
                                    if(_loc2_ && _loc1_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr251);
                           }
                           §§goto(addr210);
                           §§push(§§pop() == §§pop());
                        }
                        §§push(QuestGUIProxy.GFXID_PRODUCTION_TASK);
                        if(!_loc2_)
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc1_)
                           {
                           }
                           §§goto(addr168);
                        }
                        §§goto(addr251);
                     }
                     §§push(§§pop().questGfxId);
                     if(_loc1_ || Boolean(this))
                     {
                        §§goto(addr200);
                     }
                     §§goto(addr251);
                  }
                  return;
               }
               §§goto(addr160);
               §§push(§§pop());
            }
            §§push(this.questIcon);
            if(!(_loc2_ && Boolean(this)))
            {
               §§push("quest");
               if(_loc1_ || Boolean(this))
               {
                  §§push(this._data);
                  if(!(_loc2_ && _loc1_))
                  {
                     §§push(§§pop().questGfxId);
                     if(!_loc2_)
                     {
                        §§push(§§pop() + §§pop().toString());
                        if(_loc1_)
                        {
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc1_ || _loc2_)
                           {
                              §§goto(addr100);
                           }
                           §§goto(addr231);
                        }
                        §§goto(addr265);
                     }
                  }
               }
               §§goto(addr261);
            }
            §§goto(addr251);
         }
         §§push(this.prefixIcon);
         if(_loc1_ || _loc2_)
         {
            §§goto(addr213);
         }
         §§goto(addr325);
      }
      
      private function _QuestHeaderComponent_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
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
         }
         return _loc1_;
      }
      
      private function _QuestHeaderComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.gap = -5;
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            _loc1_.verticalCenter = 0;
            if(_loc3_)
            {
            }
            addr76:
            _loc1_.document = this;
            §§goto(addr79);
         }
         _loc1_.mxmlContent = [this._QuestHeaderComponent_HGroup1_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr76);
      }
      
      private function _QuestHeaderComponent_HGroup1_i() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr106);
         }
         _loc1_.verticalAlign = "middle";
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
               }
               addr100:
               BindingManager.executeBindings(this,"textGroup",this.textGroup);
               §§goto(addr106);
            }
            §§goto(addr73);
         }
         _loc1_.mxmlContent = [this._QuestHeaderComponent_HGroup2_c()];
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "textGroup";
            if(_loc2_)
            {
               §§goto(addr73);
            }
            addr73:
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc2_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr106);
               }
            }
            this.textGroup = _loc1_;
            if(_loc2_)
            {
               §§goto(addr100);
            }
            §§goto(addr106);
         }
         addr106:
         return _loc1_;
      }
      
      private function _QuestHeaderComponent_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._QuestHeaderComponent_Group2_c(),this._QuestHeaderComponent_LocaLabel1_i()];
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
            if(_loc3_)
            {
               §§goto(addr63);
            }
         }
         addr66:
         return _loc1_;
      }
      
      private function _QuestHeaderComponent_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.mxmlContent = [this._QuestHeaderComponent_BriskImageDynaLib1_i(),this._QuestHeaderComponent_BriskImageDynaLib2_i()];
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr66);
         }
         _loc1_.document = this;
         addr66:
         return _loc1_;
      }
      
      private function _QuestHeaderComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.left = 0;
            if(_loc3_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.dynaBmpSourceName = "quest51001";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr79:
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            §§goto(addr84);
         }
         _loc1_.id = "questIcon";
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr79);
               }
            }
            addr84:
            this.questIcon = _loc1_;
            if(_loc3_ || _loc2_)
            {
               BindingManager.executeBindings(this,"questIcon",this.questIcon);
            }
            addr100:
            return _loc1_;
         }
         §§goto(addr79);
      }
      
      private function _QuestHeaderComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.smoothing = true;
            if(_loc2_)
            {
               _loc1_.dynaLibName = "gui_ui_questSide";
               if(_loc2_)
               {
                  _loc1_.id = "prefixIcon";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr83:
                  BindingManager.executeBindings(this,"prefixIcon",this.prefixIcon);
               }
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr83);
            }
            §§goto(addr89);
         }
         this.prefixIcon = _loc1_;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr83);
         }
         addr89:
         return _loc1_;
      }
      
      private function _QuestHeaderComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.styleName = "questHeader";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.id = "headerText";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                        §§goto(addr80);
                     }
                  }
               }
            }
            this.headerText = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr80);
         }
         BindingManager.executeBindings(this,"headerText",this.headerText);
         addr80:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get headerText() : LocaLabel
      {
         return this._1977519450headerText;
      }
      
      public function set headerText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1977519450headerText;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1977519450headerText = param1;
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
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerText",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get prefixIcon() : BriskImageDynaLib
      {
         return this._1340618197prefixIcon;
      }
      
      public function set prefixIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1340618197prefixIcon;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"prefixIcon",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1340618197prefixIcon = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr54);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get questIcon() : BriskImageDynaLib
      {
         return this._1783199621questIcon;
      }
      
      public function set questIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1783199621questIcon;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"questIcon",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1783199621questIcon = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get textGroup() : HGroup
      {
         return this._1059785390textGroup;
      }
      
      public function set textGroup(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1059785390textGroup;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1059785390textGroup = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"textGroup",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

