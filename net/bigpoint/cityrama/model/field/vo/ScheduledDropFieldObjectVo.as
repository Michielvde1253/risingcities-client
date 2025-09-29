package net.bigpoint.cityrama.model.field.vo
{
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   
   public class ScheduledDropFieldObjectVo extends SpecialFieldObjectVo
   {
      private var _playAnimation:Boolean;
      
      private var _isAnimationPlaying:Boolean;
      
      public function ScheduledDropFieldObjectVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super(param1);
         }
      }
      
      override public function get isHarvestReady() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(!(_loc5_ && Boolean(this)))
         {
            if(!_buildingDTO)
            {
            }
            §§goto(addr138);
         }
         var _loc2_:int = 0;
         var _loc3_:* = _buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc4_ || Boolean(_loc2_)))
               {
                  continue;
               }
               §§push(Boolean(_loc1_));
               if(!_loc5_)
               {
                  §§push(§§pop());
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                        }
                        addr129:
                        if(§§pop())
                        {
                           if(_loc4_)
                           {
                              break;
                           }
                        }
                        continue;
                     }
                     addr88:
                     if(!§§pop())
                     {
                        continue;
                     }
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        §§push(_loc1_.timeLeft);
                        if(_loc4_)
                        {
                           addr120:
                           §§push(§§pop() == 0);
                           if(_loc4_)
                           {
                              §§push(§§pop());
                           }
                           §§pop();
                           if(_loc5_)
                           {
                              continue;
                           }
                        }
                        §§goto(addr125);
                     }
                     addr125:
                     §§push(§§pop() <= currentTimeStamp);
                     if(!_loc5_)
                     {
                        §§goto(addr129);
                     }
                     return §§pop();
                     §§push(_loc1_.expirationTime);
                  }
                  if(!§§pop())
                  {
                     if(!(_loc5_ && Boolean(_loc1_)))
                     {
                        §§goto(addr120);
                     }
                  }
                  §§goto(addr129);
               }
               §§pop();
               if(_loc5_ && Boolean(_loc2_))
               {
                  continue;
               }
               §§push(_loc1_.config.phaseType == ServerPhaseTypes.RANDOM_REWARD_HARVEST);
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  §§goto(addr88);
               }
               §§goto(addr129);
            }
            addr138:
            return false;
         }
         §§goto(addr125);
         §§push(true);
      }
      
      public function get playAnimation() : Boolean
      {
         return this._playAnimation;
      }
      
      public function set playAnimation(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._playAnimation = param1;
         }
      }
      
      public function get isAnimationPlaying() : Boolean
      {
         return this._isAnimationPlaying;
      }
      
      public function set isAnimationPlaying(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || param1)
         {
            this._isAnimationPlaying = param1;
         }
      }
      
      public function get tagType() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(configPlayfieldItemVo)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  if(configPlayfieldItemVo.tags.indexOf(ServerTagConstants.CHRISTMAS_TREE) != -1)
                  {
                     if(_loc1_ || Boolean(this))
                     {
                     }
                     §§goto(addr75);
                  }
                  else if(configPlayfieldItemVo.tags.indexOf(ServerTagConstants.CLIENT_OLYMPIC_STADIUM) != -1)
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
               }
               addr75:
               return §§pop();
               §§push(ServerTagConstants.CLIENT_OLYMPIC_STADIUM);
            }
            return "";
         }
         §§push(ServerTagConstants.CHRISTMAS_TREE);
         if(!_loc2_)
         {
            return §§pop();
         }
         §§goto(addr75);
      }
      
      override public function get isConnectedToStreet() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this.tagType != ServerTagConstants.CHRISTMAS_TREE)
            {
               if(_loc1_ || _loc2_)
               {
               }
            }
            return true;
         }
         return super.isConnectedToStreet;
      }
   }
}

