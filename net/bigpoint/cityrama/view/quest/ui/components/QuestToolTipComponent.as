package net.bigpoint.cityrama.view.quest.ui.components
{
   import net.bigpoint.cityrama.model.detailViews.vo.QuestDetailViewVo;
   import net.bigpoint.cityrama.model.detailViews.vo.QuestTaskVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class QuestToolTipComponent extends SkinnableComponent
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         _skinParts = {
            "checkmark":true,
            "headerText":true,
            "taskText":false,
            "gfxIcon":false
         };
      }
      
      public var headerText:LocaLabel;
      
      public var checkmark:BriskImageDynaLib;
      
      public var taskText:LocaLabel;
      
      public var gfxIcon:BriskImageDynaLib;
      
      private var _data:QuestDetailViewVo;
      
      private var _dataIsDirty:Boolean;
      
      public function QuestToolTipComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      public function set data(param1:QuestDetailViewVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(RandomUtilities.isEqual(param1,this._data));
            if(_loc2_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                     this._data = param1;
                     if(_loc2_)
                     {
                        this._dataIsDirty = true;
                        if(_loc2_)
                        {
                        }
                        addr60:
                        this.styleName = "complete";
                        if(_loc3_)
                        {
                        }
                     }
                     addr76:
                     invalidateProperties();
                  }
               }
               §§goto(addr78);
            }
            §§goto(addr57);
         }
         addr57:
         if(§§pop())
         {
            if(_loc2_)
            {
               §§goto(addr60);
            }
            §§goto(addr76);
         }
         else
         {
            this.styleName = "";
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr76);
            }
         }
         addr78:
         this._data.isQuestComplete;
      }
      
      override protected function commitProperties() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc1_:QuestTaskVo = null;
         var _loc2_:QuestTaskVo = null;
         var _loc3_:* = 0;
         if(_loc7_ || Boolean(_loc3_))
         {
            super.commitProperties();
            if(_loc7_)
            {
               §§push(this._dataIsDirty);
               if(_loc7_)
               {
                  §§push(§§pop());
                  if(_loc6_ && Boolean(_loc2_))
                  {
                  }
                  addr54:
                  §§pop();
                  if(_loc6_)
                  {
                  }
                  addr96:
                  for each(_loc2_ in this._data.tasks)
                  {
                     if(!_loc6_)
                     {
                        if(!_loc2_.isActive)
                        {
                           continue;
                        }
                     }
                     _loc1_ = _loc2_;
                  }
                  if(_loc7_)
                  {
                     §§push(!_loc1_);
                     if(!(_loc6_ && Boolean(_loc1_)))
                     {
                        if(§§pop())
                        {
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§pop();
                              if(!_loc6_)
                              {
                                 §§push(this._data);
                                 if(_loc7_)
                                 {
                                    §§push(§§pop().tasks);
                                    if(_loc7_ || Boolean(_loc2_))
                                    {
                                       §§push(Boolean(§§pop().length));
                                       if(_loc6_)
                                       {
                                       }
                                    }
                                    addr177:
                                    §§push(int(§§pop().length - 1));
                                    if(_loc7_ || Boolean(_loc1_))
                                    {
                                       _loc3_ = §§pop();
                                       if(_loc7_)
                                       {
                                          while(true)
                                          {
                                             §§push(_loc3_);
                                             addr245:
                                             addr347:
                                             while(true)
                                             {
                                                if(§§pop() >= 0)
                                                {
                                                   §§push(QuestTaskVo(this._data.tasks[_loc3_]).isCompleted);
                                                   if(_loc7_ || Boolean(this))
                                                   {
                                                   }
                                                   break;
                                                }
                                                addr320:
                                                if(_loc7_)
                                                {
                                                   addr249:
                                                   if(_loc1_)
                                                   {
                                                      if(!_loc6_)
                                                      {
                                                         §§push(this.taskText);
                                                         if(_loc7_ || Boolean(_loc1_))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc6_)
                                                               {
                                                               }
                                                            }
                                                            addr308:
                                                            §§push(this.gfxIcon);
                                                            if(!_loc6_)
                                                            {
                                                               if(§§pop())
                                                               {
                                                                  if(_loc7_ || Boolean(_loc1_))
                                                                  {
                                                                  }
                                                               }
                                                            }
                                                            §§pop().briskDynaVo = _loc1_.getTaskIconVo(true);
                                                            if(_loc6_)
                                                            {
                                                            }
                                                         }
                                                         addr305:
                                                         §§pop().text = _loc1_.taskText;
                                                         addr303:
                                                         if(_loc7_)
                                                         {
                                                            §§goto(addr308);
                                                         }
                                                         addr406:
                                                         §§push(this.taskText);
                                                      }
                                                      §§push(_loc1_.isCompleted);
                                                      if(_loc7_ || Boolean(this))
                                                      {
                                                      }
                                                      break;
                                                   }
                                                   §§push(this.taskText);
                                                   if(_loc7_)
                                                   {
                                                      addr403:
                                                      if(§§pop())
                                                      {
                                                         if(!_loc6_)
                                                         {
                                                            §§goto(addr406);
                                                         }
                                                      }
                                                      §§goto(addr410);
                                                   }
                                                   §§pop().text = "";
                                                   §§goto(addr410);
                                                }
                                                §§push(this.checkmark);
                                                if(_loc7_ || Boolean(_loc2_))
                                                {
                                                   addr398:
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc6_ && Boolean(_loc2_)))
                                                      {
                                                         addr345:
                                                         §§push(_loc1_.isCompleted);
                                                         break;
                                                      }
                                                   }
                                                   §§goto(addr410);
                                                }
                                                §§pop().briskDynaVo = new BriskDynaVo("gui_popups_paperPopup","checkmark_green");
                                                if(_loc6_ && Boolean(_loc1_))
                                                {
                                                   §§goto(addr406);
                                                }
                                                addr410:
                                                return;
                                                §§goto(addr308);
                                             }
                                             if(§§pop())
                                             {
                                                if(_loc7_ || Boolean(this))
                                                {
                                                   §§push(this.checkmark);
                                                   if(!(_loc6_ && Boolean(this)))
                                                   {
                                                      §§goto(addr364);
                                                   }
                                                }
                                                §§goto(addr410);
                                             }
                                             else
                                             {
                                                §§push(this.checkmark);
                                             }
                                             §§pop().briskDynaVo = new BriskDynaVo("gui_popups_paperPopup","checkmark_gray");
                                             if(!(_loc6_ && Boolean(this)))
                                             {
                                                §§goto(addr398);
                                             }
                                             §§goto(addr410);
                                          }
                                          addr244:
                                       }
                                    }
                                    while(true)
                                    {
                                       §§push(§§pop() - 1);
                                       if(_loc7_)
                                       {
                                          _loc3_ = §§pop();
                                          if(!(_loc6_ && Boolean(_loc3_)))
                                          {
                                             §§goto(addr244);
                                          }
                                          break;
                                       }
                                       §§goto(addr245);
                                    }
                                    §§goto(addr320);
                                    addr233:
                                 }
                                 addr174:
                                 §§push(§§pop().tasks);
                                 if(!_loc6_)
                                 {
                                    §§goto(addr177);
                                 }
                                 addr220:
                                 _loc1_ = §§pop()[_loc3_];
                                 §§goto(addr249);
                              }
                              addr219:
                              §§goto(addr220);
                              §§push(this._data.tasks);
                           }
                           if(§§pop())
                           {
                              if(!_loc6_)
                              {
                                 §§push(this.taskText);
                                 if(!_loc6_)
                                 {
                                    §§push(_loc1_.finishedTaskText);
                                    if(_loc7_ || Boolean(this))
                                    {
                                       §§pop().text = §§pop();
                                       if(_loc7_)
                                       {
                                          §§goto(addr308);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr305);
                                    }
                                    §§goto(addr305);
                                 }
                                 §§goto(addr249);
                              }
                              §§goto(addr345);
                           }
                           else
                           {
                              §§push(this.taskText);
                              if(_loc7_ || Boolean(_loc1_))
                              {
                                 §§goto(addr303);
                              }
                              else
                              {
                                 §§goto(addr403);
                              }
                           }
                           §§goto(addr403);
                        }
                        if(§§pop())
                        {
                           if(_loc7_)
                           {
                              §§push(this._data);
                              if(_loc7_ || Boolean(_loc3_))
                              {
                                 §§goto(addr174);
                              }
                              §§goto(addr219);
                           }
                           §§goto(addr398);
                        }
                        §§goto(addr249);
                     }
                     while(true)
                     {
                        if(§§pop())
                        {
                           if(_loc7_)
                           {
                              §§goto(addr219);
                           }
                           §§goto(addr308);
                        }
                        else
                        {
                           §§push(_loc3_);
                           if(!(_loc6_ && Boolean(_loc2_)))
                           {
                              §§goto(addr233);
                           }
                           §§goto(addr245);
                        }
                     }
                  }
                  §§goto(addr398);
               }
               if(§§pop())
               {
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§goto(addr54);
                  }
               }
               addr60:
               if(§§pop())
               {
                  if(_loc7_ || Boolean(this))
                  {
                  }
                  §§goto(addr96);
               }
               §§goto(addr403);
            }
            §§goto(addr60);
            §§push(Boolean(this._data));
         }
         this._dataIsDirty = false;
         if(_loc7_ || Boolean(_loc2_))
         {
            §§push(this.headerText);
            if(_loc7_)
            {
               if(§§pop())
               {
                  if(_loc7_ || Boolean(_loc3_))
                  {
                  }
               }
               §§goto(addr54);
            }
            addr92:
            §§pop().text = this._data.questHeader;
            §§goto(addr54);
         }
         §§goto(addr92);
         §§push(this.headerText);
      }
      
      override protected function measure() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super.measure();
            if(_loc3_)
            {
               if(measuredHeight % 2 != 0)
               {
                  if(!(_loc4_ && _loc2_))
                  {
                     var _loc1_:* = §§findproperty(measuredHeight);
                     var _loc2_:* = _loc1_.measuredHeight + 1;
                     if(_loc3_ || Boolean(_loc2_))
                     {
                        _loc1_.measuredHeight = _loc2_;
                     }
                  }
               }
            }
         }
      }
   }
}

