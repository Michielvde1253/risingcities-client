package net.bigpoint.cityrama.view.quest.ui.components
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
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.states.State;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestDetailViewVo;
   import net.bigpoint.cityrama.view.quest.ui.skin.QuestSideListSkin;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.List;
   
   public class QuestSideMenu extends Group implements IStateClient2
   {
      private var _1526896411elementContainer:Group;
      
      private var _1177280081itemList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:Vector.<QuestDetailViewVo>;
      
      private var _dataIsDirty:Boolean;
      
      public function QuestSideMenu()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ || Boolean(this))
               {
               }
               §§goto(addr60);
            }
            §§goto(addr55);
         }
         this.minWidth = 70;
         if(_loc1_ || Boolean(this))
         {
            addr55:
            this.minHeight = 268;
            if(_loc1_)
            {
               §§goto(addr60);
            }
            addr60:
            this.mxmlContent = [this._QuestSideMenu_List1_i(),this._QuestSideMenu_Group2_i()];
            if(_loc1_)
            {
               addr76:
               this.currentState = "normal";
               if(_loc1_)
               {
               }
               §§goto(addr98);
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
            addr98:
            return;
         }
         §§goto(addr76);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:Vector.<QuestDetailViewVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(RandomUtilities.isEqual(param1,this._data));
            if(_loc2_)
            {
               §§push(!§§pop());
               if(_loc2_ || _loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§pop();
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(param1.length > 0);
               }
            }
            if(§§pop())
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr75);
         }
         this._dataIsDirty = true;
         if(_loc2_)
         {
            this._data = param1;
            if(_loc2_)
            {
            }
            §§goto(addr75);
         }
         invalidateProperties();
         addr75:
      }
      
      override protected function commitProperties() : void
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc1_:* = false;
         var _loc2_:QuestDetailViewVo = null;
         var _loc3_:ArrayCollection = null;
         var _loc4_:QuestDetailViewVo = null;
         var _loc5_:QuestDetailViewVo = null;
         var _loc6_:Vector.<Number> = null;
         var _loc7_:* = 0;
         var _loc8_:ArrayCollection = null;
         var _loc9_:* = 0;
         var _loc10_:QuestDetailViewVo = null;
         if(!_loc14_)
         {
            super.commitProperties();
            if(_loc13_)
            {
               §§push(this._dataIsDirty);
               if(!(_loc14_ && _loc1_))
               {
                  §§goto(addr579);
               }
               _loc1_ = §§pop();
            }
         }
         var _loc11_:* = 0;
         for each(_loc2_ in this._data)
         {
            if(_loc13_)
            {
               §§push(_loc2_.isQuestComplete);
               if(_loc13_)
               {
                  §§push(§§pop());
                  if(_loc13_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(!_loc14_)
                        {
                           §§pop();
                           if(_loc13_ || _loc1_)
                           {
                           }
                           addr141:
                           break;
                        }
                     }
                     addr131:
                     if(!§§pop())
                     {
                        continue;
                     }
                     if(_loc13_ || Boolean(_loc3_))
                     {
                        §§push(true);
                     }
                     §§goto(addr141);
                  }
                  addr123:
                  §§push(§§pop());
                  if(_loc13_ || Boolean(_loc3_))
                  {
                     §§goto(addr131);
                  }
               }
               addr140:
               _loc1_ = §§pop();
               §§goto(addr141);
            }
            §§push(_loc2_.changed);
            if(!(_loc14_ && _loc1_))
            {
               §§goto(addr123);
            }
            §§goto(addr140);
         }
         if(!(_loc14_ && Boolean(_loc2_)))
         {
            if(!_loc14_)
            {
               §§push(!this.itemList.dataProvider);
               if(_loc13_ || _loc1_)
               {
                  addr187:
                  if(!§§pop())
                  {
                     if(_loc14_ && _loc1_)
                     {
                     }
                     addr186:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc13_ || Boolean(_loc2_))
                     {
                        addr195:
                        this._data.sort(this.sortOnLastUpdate);
                        if(!(_loc14_ && Boolean(_loc3_)))
                        {
                           _loc3_ = new ArrayCollection();
                           if(!(_loc14_ && Boolean(_loc2_)))
                           {
                              _loc11_ = 0;
                              if(!(_loc14_ && _loc1_))
                              {
                                 for each(_loc4_ in this._data)
                                 {
                                    if(_loc13_ || Boolean(_loc3_))
                                    {
                                       _loc3_.addItem(_loc4_);
                                    }
                                 }
                              }
                              if(_loc13_)
                              {
                              }
                              addr258:
                           }
                           this.itemList.dataProvider = _loc3_;
                           §§goto(addr258);
                        }
                        §§goto(addr579);
                     }
                  }
                  else
                  {
                     _loc11_ = 0;
                     if(_loc14_ && Boolean(_loc2_))
                     {
                     }
                     addr390:
                  }
                  _loc8_ = this.itemList.dataProvider as ArrayCollection;
                  _loc6_ = new Vector.<Number>();
                  if(_loc13_ || Boolean(_loc3_))
                  {
                     §§push(0);
                     if(!_loc14_)
                     {
                        _loc9_ = §§pop();
                        if(!_loc14_)
                        {
                           loop2:
                           while(true)
                           {
                              §§push(_loc9_);
                              if(!_loc14_)
                              {
                                 if(§§pop() < _loc8_.length)
                                 {
                                    _loc10_ = _loc8_.getItemAt(_loc9_) as QuestDetailViewVo;
                                    if(!(_loc14_ && Boolean(this)))
                                    {
                                       §§push(-1);
                                       if(!_loc14_)
                                       {
                                          _loc7_ = §§pop();
                                          if(!_loc14_)
                                          {
                                             §§push(0);
                                             if(_loc13_ || _loc1_)
                                             {
                                             }
                                             addr487:
                                             if(§§pop() == -1)
                                             {
                                                if(!_loc13_)
                                                {
                                                   continue;
                                                }
                                                addr491:
                                                _loc6_.push(_loc10_.questID);
                                                if(!_loc13_)
                                                {
                                                   continue;
                                                }
                                             }
                                          }
                                       }
                                       _loc11_ = §§pop();
                                       if(!_loc14_)
                                       {
                                          for each(_loc5_ in this._data)
                                          {
                                             if(_loc13_)
                                             {
                                                if(_loc10_.questID != _loc5_.questID)
                                                {
                                                   continue;
                                                }
                                                if(!(_loc13_ || _loc1_))
                                                {
                                                   continue;
                                                }
                                             }
                                             §§push(_loc9_);
                                             if(_loc13_)
                                             {
                                                §§push(§§pop());
                                             }
                                             _loc7_ = §§pop();
                                          }
                                       }
                                       if(!_loc14_)
                                       {
                                          §§goto(addr487);
                                          §§push(_loc7_);
                                       }
                                       §§goto(addr491);
                                    }
                                    _loc9_++;
                                    continue;
                                 }
                                 if(_loc13_)
                                 {
                                 }
                                 while(true)
                                 {
                                    _loc6_.shift();
                                    addr576:
                                    while(_loc6_.length)
                                    {
                                       §§push(0);
                                       if(_loc13_)
                                       {
                                          break loop2;
                                       }
                                    }
                                    §§goto(addr579);
                                 }
                              }
                              break;
                           }
                           while(true)
                           {
                              _loc9_ = §§pop();
                              if(_loc13_)
                              {
                                 while(true)
                                 {
                                    §§push(_loc9_);
                                 }
                              }
                              §§goto(addr574);
                           }
                        }
                     }
                     while(true)
                     {
                        if(§§pop() >= this.itemList.dataProvider.length)
                        {
                           if(!(_loc14_ && Boolean(_loc3_)))
                           {
                              §§goto(addr574);
                           }
                           addr579:
                           if(§§pop())
                           {
                              if(!(_loc14_ && Boolean(this)))
                              {
                                 this._dataIsDirty = false;
                                 if(!(_loc14_ && _loc1_))
                                 {
                                    §§push(false);
                                 }
                              }
                           }
                           return;
                        }
                        _loc10_ = this.itemList.dataProvider.getItemAt(_loc9_) as QuestDetailViewVo;
                        if(_loc10_.questID == _loc6_[0])
                        {
                           if(!(_loc14_ && Boolean(_loc2_)))
                           {
                              this.itemList.dataProvider.removeItemAt(_loc9_);
                              if(!(_loc13_ || _loc1_))
                              {
                                 continue;
                              }
                              §§goto(addr574);
                           }
                        }
                        else
                        {
                           _loc9_++;
                           if(_loc13_)
                           {
                              continue;
                           }
                        }
                        §§goto(addr576);
                     }
                  }
                  §§goto(addr576);
               }
               §§pop();
               if(_loc13_ || Boolean(_loc2_))
               {
               }
               §§goto(addr195);
            }
            §§push(_loc1_);
            if(!_loc14_)
            {
               §§goto(addr186);
            }
            §§goto(addr187);
         }
         for each(_loc5_ in this._data)
         {
            if(!(_loc14_ && Boolean(_loc3_)))
            {
               _loc7_ = -1;
            }
            _loc8_ = this.itemList.dataProvider as ArrayCollection;
            if(!_loc14_)
            {
               §§push(0);
               if(!_loc14_)
               {
                  _loc9_ = §§pop();
                  if(!(_loc13_ || _loc1_))
                  {
                     continue;
                  }
                  while(true)
                  {
                     §§push(_loc9_);
                     if(_loc13_ || _loc1_)
                     {
                        if(§§pop() < _loc8_.length)
                        {
                           _loc10_ = _loc8_.getItemAt(_loc9_) as QuestDetailViewVo;
                           if(_loc10_.questID == _loc5_.questID)
                           {
                              if(!_loc13_)
                              {
                                 continue;
                              }
                              §§push(_loc9_);
                              if(!_loc14_)
                              {
                                 §§push(§§pop());
                              }
                              _loc7_ = §§pop();
                              if(!(_loc13_ || Boolean(this)))
                              {
                                 continue;
                              }
                           }
                           _loc9_++;
                           continue;
                        }
                        if(_loc13_ || _loc1_)
                        {
                           §§push(_loc7_);
                           break;
                        }
                     }
                     break;
                  }
               }
               if(§§pop() != -1)
               {
                  this.itemList.dataProvider.setItemAt(_loc5_,_loc7_);
                  continue;
               }
               if(!_loc14_)
               {
                  this.itemList.dataProvider.addItemAt(_loc5_,0);
                  if(!(_loc13_ || Boolean(this)))
                  {
                     continue;
                  }
               }
            }
         }
         §§goto(addr390);
      }
      
      private function sortOnLastUpdate(param1:QuestDetailViewVo, param2:QuestDetailViewVo) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(param1.lastUpdated);
            if(_loc3_ || _loc3_)
            {
               addr60:
               §§push(param2.lastUpdated);
               if(!_loc4_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(-1);
                        if(_loc3_)
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr71);
                  }
                  §§push(param1.lastUpdated);
               }
               if(§§pop() < §§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(1);
                     if(_loc3_ || Boolean(param1))
                     {
                        addr71:
                        return §§pop();
                     }
                  }
                  §§goto(addr73);
               }
            }
            §§goto(addr60);
            §§push(param2.lastUpdated);
         }
         addr73:
         0;
         return §§pop();
      }
      
      private function _QuestSideMenu_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(_loc2_)
         {
            _loc1_.styleName = "sideMenu";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.itemRenderer = this._QuestSideMenu_ClassFactory1_c();
               if(!_loc3_)
               {
                  _loc1_.setStyle("skinClass",QuestSideListSkin);
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.id = "itemList";
                     if(_loc2_ || _loc3_)
                     {
                     }
                     §§goto(addr91);
                  }
               }
               §§goto(addr85);
            }
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr85);
         }
         addr80:
         this.itemList = _loc1_;
         if(!_loc3_)
         {
            addr85:
            BindingManager.executeBindings(this,"itemList",this.itemList);
            §§goto(addr91);
         }
         addr91:
         return _loc1_;
      }
      
      private function _QuestSideMenu_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.generator = QuestSideItemRenderer;
         }
         return _loc1_;
      }
      
      private function _QuestSideMenu_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.top = 16;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.left = 70;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "elementContainer";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ || _loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr90);
               }
            }
            §§goto(addr84);
         }
         this.elementContainer = _loc1_;
         if(_loc3_)
         {
            addr84:
            BindingManager.executeBindings(this,"elementContainer",this.elementContainer);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get elementContainer() : Group
      {
         return this._1526896411elementContainer;
      }
      
      public function set elementContainer(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1526896411elementContainer;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"elementContainer",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1526896411elementContainer = param1;
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr54);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get itemList() : List
      {
         return this._1177280081itemList;
      }
      
      public function set itemList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1177280081itemList;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1177280081itemList = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"itemList",_loc2_,param1));
            }
         }
      }
   }
}

