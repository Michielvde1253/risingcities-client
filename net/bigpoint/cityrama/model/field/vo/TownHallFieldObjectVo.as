package net.bigpoint.cityrama.model.field.vo
{
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   
   public class TownHallFieldObjectVo extends SpecialFieldObjectVo
   {
      private var _fakeAnimationForQuest:String;
      
      public function TownHallFieldObjectVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super(param1);
         }
      }
      
      public function get fakeAnimationForQuest() : String
      {
         return this._fakeAnimationForQuest;
      }
      
      public function set fakeAnimationForQuest(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._fakeAnimationForQuest = param1;
         }
      }
      
      override public function set userInteractionLocked(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            super.userInteractionLocked = param1;
         }
      }
      
      override public function get isHarvestReady() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         if(!_loc4_)
         {
            if(!_buildingDTO)
            {
            }
            §§goto(addr134);
         }
         var _loc2_:int = 0;
         var _loc3_:* = _buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc5_ || Boolean(this))
               {
                  §§push(Boolean(_loc1_));
                  if(!_loc4_)
                  {
                     §§push(§§pop());
                     if(!_loc4_)
                     {
                        if(§§pop())
                        {
                           if(!_loc4_)
                           {
                              §§pop();
                              if(!_loc5_)
                              {
                                 continue;
                              }
                              §§push(_loc1_.config.phaseType == ServerPhaseTypes.RANDOM_REWARD_HARVEST);
                              if(_loc5_)
                              {
                              }
                              addr90:
                              §§push(§§pop());
                           }
                           addr99:
                           §§pop();
                           if(_loc5_ || Boolean(_loc2_))
                           {
                           }
                           §§push(true);
                           break;
                        }
                        if(!§§pop())
                        {
                           continue;
                        }
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§push(_loc1_.timeLeft);
                           if(_loc5_ || Boolean(this))
                           {
                              §§push(§§pop() == 0);
                              if(!_loc4_)
                              {
                                 §§goto(addr90);
                              }
                           }
                           addr116:
                           §§push(§§pop() <= currentTimeStamp);
                           if(_loc4_)
                           {
                           }
                           break;
                        }
                     }
                     if(!§§pop())
                     {
                        if(_loc5_ || _loc3_)
                        {
                           §§goto(addr99);
                        }
                        break;
                     }
                  }
                  if(!§§pop())
                  {
                     continue;
                  }
                  if(!(_loc5_ || Boolean(_loc2_)))
                  {
                     continue;
                  }
                  §§goto(addr99);
               }
               §§goto(addr116);
               §§push(_loc1_.expirationTime);
            }
            addr134:
            return false;
         }
         return §§pop();
      }
      
      override public function get activePhases() : Vector.<PhaseDTO>
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:PhaseDTO = null;
         var _loc1_:Vector.<PhaseDTO> = new Vector.<PhaseDTO>();
         var _loc3_:int = 0;
         for each(_loc2_ in _buildingDTO.activePhases)
         {
            if(_loc5_ || Boolean(_loc3_))
            {
               if(_loc2_.config.phaseType != ServerPhaseTypes.RANDOM_REWARD_HARVEST)
               {
                  _loc1_.push(_loc2_);
                  continue;
               }
               if(!(_loc5_ || Boolean(_loc2_)))
               {
                  continue;
               }
               _loc1_.unshift(_loc2_);
               if(!(_loc5_ || Boolean(_loc1_)))
               {
                  continue;
               }
            }
         }
         return _loc1_;
      }
      
      override public function isReadyForUpgrade() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.isHarvestReady);
            if(_loc2_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     §§push(false);
                     if(_loc2_ || _loc1_)
                     {
                        return §§pop();
                     }
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         super.isReadyForUpgrade();
         return §§pop();
      }
   }
}

