package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigPhaseDTO
   {
      private var _listEntryOutputs:Vector.<ConfigOutputDTO>;
      
      private var _listTriggerOutput:Vector.<ConfigOutputDTO>;
      
      private var _instantFinshOutput:Vector.<ConfigOutputDTO>;
      
      private var _duration:ConfigDurationVo;
      
      private var _phaseOrderId:int;
      
      private var _phaseType:String;
      
      private var _phaseId:Number;
      
      public function ConfigPhaseDTO(param1:Object)
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         if(!_loc7_)
         {
            super();
            if(_loc8_ || Boolean(_loc3_))
            {
               this._listEntryOutputs = new Vector.<ConfigOutputDTO>();
               if(_loc8_ || Boolean(this))
               {
                  this._listTriggerOutput = new Vector.<ConfigOutputDTO>();
                  if(_loc8_)
                  {
                  }
                  addr72:
                  var _loc5_:* = 0;
                  var _loc6_:* = param1.eo;
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc6_,_loc5_));
                     if(!_loc7_)
                     {
                        if(§§pop())
                        {
                           _loc2_ = §§nextvalue(_loc5_,_loc6_);
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              this._listEntryOutputs.push(new ConfigOutputDTO(_loc2_));
                           }
                           continue;
                        }
                        if(_loc8_ || Boolean(_loc2_))
                        {
                           if(_loc8_ || Boolean(this))
                           {
                              if(_loc8_)
                              {
                                 addr120:
                                 if(param1.to != null)
                                 {
                                    if(!(_loc7_ && Boolean(_loc3_)))
                                    {
                                       §§push(0);
                                       if(!_loc7_)
                                       {
                                          _loc5_ = §§pop();
                                          if(_loc8_)
                                          {
                                             _loc6_ = param1.to;
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc6_,_loc5_));
                                                if(_loc8_ || Boolean(_loc2_))
                                                {
                                                   break loop0;
                                                }
                                                break;
                                             }
                                             loop2:
                                             while(§§pop())
                                             {
                                                _loc4_ = §§nextvalue(_loc5_,_loc6_);
                                                if(_loc8_)
                                                {
                                                   this._instantFinshOutput.push(new ConfigOutputDTO(_loc4_));
                                                }
                                                while(true)
                                                {
                                                   continue loop2;
                                                }
                                             }
                                             addr168:
                                             addr225:
                                          }
                                          §§goto(addr227);
                                       }
                                       §§goto(addr202);
                                    }
                                 }
                                 addr190:
                                 if(param1.ifc != null)
                                 {
                                    if(_loc8_ || Boolean(_loc2_))
                                    {
                                       addr202:
                                       _loc5_ = §§pop();
                                       if(_loc8_)
                                       {
                                          _loc6_ = param1.ifc;
                                          §§goto(addr224);
                                       }
                                       addr227:
                                       if(!(_loc7_ && Boolean(this)))
                                       {
                                          addr235:
                                          if(param1.d != null)
                                          {
                                             if(_loc7_ && Boolean(_loc3_))
                                             {
                                             }
                                             addr254:
                                          }
                                          else
                                          {
                                             this._duration = new ConfigDurationVo({"d":0});
                                             if(_loc7_)
                                             {
                                             }
                                          }
                                          §§goto(addr293);
                                       }
                                       this._duration = new ConfigDurationVo(param1.d);
                                       if(_loc8_)
                                       {
                                          §§goto(addr254);
                                       }
                                       this._phaseId = param1.pid as Number;
                                       addr293:
                                       return;
                                       §§push(0);
                                    }
                                    §§goto(addr293);
                                 }
                                 §§goto(addr235);
                              }
                              this._phaseOrderId = param1.oid as int;
                              if(!_loc7_)
                              {
                                 addr279:
                                 this._phaseType = param1.t as String;
                                 if(_loc7_)
                                 {
                                 }
                                 §§goto(addr235);
                              }
                              §§goto(addr227);
                           }
                           addr187:
                           if(_loc8_)
                           {
                              §§goto(addr190);
                           }
                           §§goto(addr279);
                        }
                        §§goto(addr227);
                     }
                     break;
                  }
                  while(true)
                  {
                     if(!§§pop())
                     {
                        if(_loc8_ || Boolean(param1))
                        {
                           if(!_loc7_)
                           {
                              §§goto(addr187);
                           }
                           §§goto(addr227);
                        }
                        §§goto(addr226);
                     }
                     else
                     {
                        _loc3_ = §§nextvalue(_loc5_,_loc6_);
                        if(_loc8_ || Boolean(_loc3_))
                        {
                           this._listTriggerOutput.push(new ConfigOutputDTO(_loc3_));
                        }
                        §§goto(addr168);
                     }
                  }
               }
            }
            addr63:
            if(param1 != null)
            {
               if(!_loc7_)
               {
                  addr68:
                  if(param1.eo != null)
                  {
                  }
                  §§goto(addr120);
               }
               §§goto(addr72);
            }
            §§goto(addr235);
         }
         this._instantFinshOutput = new Vector.<ConfigOutputDTO>();
         if(_loc8_)
         {
            §§goto(addr63);
         }
         §§goto(addr68);
      }
      
      public function get listEntryOutputs() : Vector.<ConfigOutputDTO>
      {
         return this._listEntryOutputs;
      }
      
      public function getListEntryOutputByType(param1:String, param2:String = null) : ConfigOutputDTO
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ConfigOutputDTO = null;
         var _loc4_:int = 0;
         var _loc5_:* = this._listEntryOutputs;
         while(true)
         {
            for each(_loc3_ in _loc5_)
            {
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§push(_loc3_.type);
                  if(_loc6_)
                  {
                     §§push(param1);
                     if(!_loc7_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc6_)
                           {
                              §§push(_loc3_.resourceConfig);
                              if(_loc6_)
                              {
                                 §§push(§§pop() == null);
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    §§push(!§§pop());
                                    if(_loc7_ && Boolean(_loc3_))
                                    {
                                       addr111:
                                       §§pop();
                                       if(_loc6_ || Boolean(param1))
                                       {
                                       }
                                    }
                                    §§push(§§pop());
                                    if(_loc6_)
                                    {
                                       if(§§pop())
                                       {
                                          if(!(_loc7_ && Boolean(param1)))
                                          {
                                             §§pop();
                                             if(_loc7_)
                                             {
                                                continue;
                                             }
                                             §§push(_loc3_.resourceConfig);
                                          }
                                       }
                                    }
                                    addr108:
                                    if(!§§pop())
                                    {
                                       if(_loc7_)
                                       {
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc6_ || Boolean(this))
                                       {
                                          break;
                                       }
                                    }
                                    continue;
                                    break;
                                 }
                                 addr107:
                                 §§goto(addr108);
                                 §§push(§§pop());
                              }
                              §§push(§§pop().type);
                              if(!(_loc7_ && Boolean(this)))
                              {
                                 §§push(param2);
                              }
                           }
                           break;
                        }
                        continue;
                     }
                     §§push(§§pop() == §§pop());
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        §§goto(addr107);
                     }
                     §§goto(addr111);
                  }
                  addr127:
                  §§goto(addr108);
                  §§push(§§pop() == null);
               }
               §§goto(addr127);
               §§push(param2);
            }
            return null;
         }
         return _loc3_;
      }
      
      public function getListTriggerOutputByType(param1:String, param2:String = null) : ConfigOutputDTO
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ConfigOutputDTO = null;
         var _loc4_:int = 0;
         var _loc5_:* = this._listTriggerOutput;
         while(true)
         {
            for each(_loc3_ in _loc5_)
            {
               if(!_loc6_)
               {
                  §§push(_loc3_.type);
                  if(!_loc6_)
                  {
                     §§push(param1);
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc6_ && Boolean(param1))
                           {
                           }
                           break;
                        }
                        continue;
                     }
                     addr120:
                     §§push(§§pop() == §§pop());
                     if(_loc7_ || Boolean(param2))
                     {
                        addr111:
                        if(!§§pop())
                        {
                           if(_loc7_)
                           {
                              §§pop();
                              if(!_loc6_)
                              {
                                 addr117:
                                 §§push(param2);
                              }
                              break;
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc7_)
                        {
                           break;
                        }
                     }
                     continue;
                  }
                  addr118:
                  §§goto(addr120);
                  §§push(§§pop() == null);
               }
               §§push(_loc3_.resourceConfig);
               if(!_loc6_)
               {
                  §§push(§§pop() == null);
                  if(_loc7_)
                  {
                     §§push(!§§pop());
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§push(§§pop());
                        if(_loc7_)
                        {
                           if(§§pop())
                           {
                              if(!_loc6_)
                              {
                                 §§pop();
                                 if(!_loc6_)
                                 {
                                    §§push(_loc3_.resourceConfig);
                                 }
                                 §§goto(addr117);
                              }
                           }
                        }
                        §§goto(addr111);
                     }
                     §§goto(addr120);
                  }
                  §§goto(addr111);
               }
               §§push(§§pop().type);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  §§goto(addr120);
                  §§push(param2);
               }
               §§goto(addr118);
            }
            return null;
         }
         return _loc3_;
      }
      
      public function get phaseOrderId() : int
      {
         return this._phaseOrderId;
      }
      
      public function get phaseType() : String
      {
         return this._phaseType;
      }
      
      public function get phaseId() : Number
      {
         return this._phaseId;
      }
      
      public function get durationConfig() : ConfigDurationVo
      {
         return this._duration;
      }
      
      public function get listTriggerOutput() : Vector.<ConfigOutputDTO>
      {
         return this._listTriggerOutput;
      }
      
      public function get instantFinshOutput() : Vector.<ConfigOutputDTO>
      {
         return this._instantFinshOutput;
      }
      
      public function set listEntryOutputs(param1:Vector.<ConfigOutputDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._listEntryOutputs = param1;
         }
      }
      
      public function clone() : ConfigPhaseDTO
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigOutputDTO = null;
         var _loc1_:ConfigPhaseDTO = new ConfigPhaseDTO(null);
         if(_loc6_)
         {
            _loc1_._duration = this._duration;
            if(_loc6_)
            {
            }
            addr42:
            var _loc3_:int = 0;
            for each(_loc2_ in this._listEntryOutputs)
            {
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  _loc1_._listEntryOutputs.push(_loc2_);
               }
            }
            if(!(_loc5_ && Boolean(_loc3_)))
            {
               _loc1_._listTriggerOutput = this._listTriggerOutput;
               if(_loc5_ && Boolean(_loc1_))
               {
               }
               §§goto(addr113);
            }
            _loc1_._phaseId = this._phaseId;
            if(!(_loc5_ && Boolean(this)))
            {
               addr113:
               _loc1_._phaseOrderId = this._phaseOrderId;
               if(!(_loc5_ && Boolean(this)))
               {
                  addr124:
                  _loc1_._phaseType = this._phaseType;
               }
               return _loc1_;
            }
            §§goto(addr124);
         }
         _loc1_._instantFinshOutput = this._instantFinshOutput;
         if(_loc6_)
         {
            _loc1_._listEntryOutputs = new Vector.<ConfigOutputDTO>();
         }
         §§goto(addr42);
      }
   }
}

