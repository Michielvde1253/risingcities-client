package net.bigpoint.cityrama.view.assistants.ui.components
{
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.model.assistants.vo.PatrolViewVo;
   import net.bigpoint.cityrama.view.assistants.ui.skins.PatrolRunningInfoSkin;
   import net.bigpoint.cityrama.view.assistants.ui.skins.PatrolVacantInfoSkin;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.supportClasses.SkinnableComponent;
   
   public class PatrolInfoComponent extends SkinnableComponent
   {
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _skinParts = {
            "infoText":false,
            "header":true,
            "progressTimer":false
         };
      }
      
      public var header:LocaLabel;
      
      public var infoText:LocaLabel;
      
      public var progressTimer:TimerBarComponent;
      
      private var _data:PatrolViewVo;
      
      private var _isDirty:Boolean;
      
      public function PatrolInfoComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = null;
         if(!(_loc2_ && Boolean(this)))
         {
            super.commitProperties();
            if(_loc2_ && _loc3_)
            {
            }
            addr228:
            this.infoText.text = ResourceManager.getInstance().getString(String("rcl.miniLayer.streetPatrol"),String("rcl.miniLayer.streetPatrol.info.vacant"));
            addr229:
            return;
            addr217:
            addr219:
         }
         §§push(this._data);
         if(!(_loc2_ && _loc3_))
         {
            §§push(§§pop());
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               if(§§pop())
               {
                  if(_loc3_)
                  {
                     §§pop();
                     if(_loc3_)
                     {
                        §§push(this._isDirty);
                        if(_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc3_)
                           {
                           }
                        }
                        addr95:
                        if(§§pop())
                        {
                           if(_loc2_ && _loc2_)
                           {
                           }
                           addr127:
                           §§push(ResourceManager.getInstance().getString(String("rcl.miniLayer.streetPatrol"),String("rcl.miniLayer.streetPatrol.info.running")));
                           if(_loc3_ || _loc3_)
                           {
                              §§push(§§pop());
                           }
                           _loc1_ = §§pop();
                           if(!(_loc2_ && Boolean(this)))
                           {
                              addr152:
                              §§push(this.infoText);
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§push(StringUtil.substitute(_loc1_,this._data.emergencyRate));
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                    §§pop().text = §§pop();
                                    if(!_loc2_)
                                    {
                                       addr177:
                                       §§push(this.progressTimer);
                                       if(!(_loc2_ && _loc2_))
                                       {
                                          addr197:
                                          if(§§pop())
                                          {
                                             if(!_loc2_)
                                             {
                                                addr189:
                                                §§push(this.progressTimer);
                                             }
                                          }
                                       }
                                       §§pop().data = this._data.timerVo;
                                       if(_loc3_)
                                       {
                                          §§goto(addr197);
                                       }
                                    }
                                    §§goto(addr229);
                                 }
                                 §§goto(addr228);
                              }
                           }
                           §§goto(addr217);
                        }
                        else
                        {
                           §§push(this.infoText);
                           if(!(_loc2_ && _loc2_))
                           {
                              addr214:
                              if(§§pop())
                              {
                                 if(_loc3_)
                                 {
                                    §§goto(addr228);
                                 }
                              }
                              §§goto(addr228);
                           }
                        }
                        §§goto(addr219);
                     }
                     §§push(this.infoText);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        if(§§pop())
                        {
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§goto(addr127);
                           }
                           §§goto(addr189);
                        }
                        §§goto(addr177);
                     }
                     else
                     {
                        §§goto(addr214);
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(!(_loc2_ && _loc2_))
               {
                  §§push(this.header);
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     addr92:
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§push(this.header);
                        }
                     }
                     §§push(this._data);
                  }
                  §§pop().text = this._data.name;
                  if(_loc3_)
                  {
                     §§goto(addr92);
                  }
                  §§goto(addr152);
               }
            }
            §§goto(addr228);
         }
         §§goto(addr95);
         §§push(§§pop().isActive);
      }
      
      public function set data(param1:PatrolViewVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            §§push(RandomUtilities.isEqual(param1,this._data));
            if(_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc3_)
                  {
                     this._data = param1;
                     if(!(_loc2_ && _loc2_))
                     {
                        this._isDirty = true;
                        §§goto(addr96);
                     }
                  }
                  addr82:
               }
               §§goto(addr94);
            }
            if(§§pop())
            {
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr94);
            }
            else
            {
               setStyle("skinClass",PatrolVacantInfoSkin);
               if(!(_loc2_ && _loc3_))
               {
                  addr94:
                  invalidateProperties();
                  §§goto(addr96);
               }
            }
            §§goto(addr96);
         }
         setStyle("skinClass",PatrolRunningInfoSkin);
         if(_loc3_ || _loc2_)
         {
            §§goto(addr82);
         }
         addr96:
         if(!(_loc2_ && _loc2_))
         {
            §§push(this._data.isActive);
         }
      }
   }
}

