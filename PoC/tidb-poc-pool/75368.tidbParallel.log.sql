select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c5 as c2, 
  GREATEST
-- 1267040926
(
    FIELD
-- 680007057
(
      subq_0.c8,
      subq_0.c4),
    subq_0.c3) as c3, 
  subq_0.c5 as c4, 
  subq_0.c6 as c5, 
  case when case when subq_0.c7 is not NULL then (select ttt from students3)
           else (select ttt from students3)
           end
         AND
-- 474613996
 subq_0.c5 then subq_0.c8 else subq_0.c8 end
     as c6, 
  case when ((1=1)) 
      or ((select ttt from students3)
           <
-- 601385644
 subq_0.c3) then subq_0.c8 else subq_0.c8 end
     as c7, 
  subq_0.c8 as c8
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_1.student_id as c1, 
        case when ref_10.ttt <=
-- 434248626
 ref_3.xxxxxxxx then ref_1.student_id3 else ref_1.student_id3 end
           as c2, 
        ref_10.xxxxxxxx as c3, 
        ref_4.xxxxxxxx as c4, 
        40 as c5, 
        ref_5.student_id3 as c6, 
        ref_2.student_id3 as c7, 
        ref_3.xxxxxxxx as c8
      from 
        students as ref_0
                inner join students as ref_1
                  left join students as ref_2
                  on (((select ttt from students3)
                           |
-- 1338299904
 ref_1.student_id2) 
                      or (ref_2.student_id2 is NULL))
                on ((select student_id4 from students3)
                       >
-- 1662981776
 15)
              left join students3 as ref_3
              on (ref_1.student_id3 %
-- 149798315
 ref_3.ttt)
            left join students3 as ref_4
            on (ref_1.student_id is not NULL)
          left join students as ref_5
                left join students as ref_6
                on ((ref_5.student_id3 !=
-- 35005211
 null) 
                    and (((((select ttt from students3)
                               /
-- 653468858
 null) 
                          and (EXISTS (
                            select  
                                (select ttt from students3)
                                   as c0, 
                                ref_5.student_id3 as c1, 
                                ref_6.student_id as c2, 
                                ref_7.student_id as c3, 
                                ref_5.student_id3 as c4, 
                                ref_6.student_id2 as c5
                              from 
                                students as ref_7
                              where (EXISTS (
                                  select  
                                      ref_6.student_id2 as c0, 
                                      ref_5.student_id2 as c1, 
                                      ref_8.student_id as c2
                                    from 
                                      students as ref_8
                                    where (1=1))) 
                                and (EXISTS (
                                  select  
                                      ref_9.student_id4 as c0, 
                                      ref_5.student_id2 as c1
                                    from 
                                      students3 as ref_9
                                    where ref_9.xxxxxxxx LIKE
-- 733053144
 ref_9.ttt))))) 
                        and ((select xxxxxxxx from students3)
                             *
-- 2142757034
 (select ttt from students3)
                            )) 
                      and (ref_6.student_id2 is not NULL)))
              inner join students3 as ref_10
              on ((select xxxxxxxx from students3)
                     *
-- 350322227
 null)
            left join students as ref_11
            on (null =
-- 195740084
 ref_10.ttt)
          on (ref_4.xxxxxxxx |
-- 409544918
 ref_10.xxxxxxxx)
      where ref_1.student_id2 |
-- 29777560
 nullif(ref_6.student_id2,
          ref_0.student_id3)) as subq_0
where nullif(null,
    case when ((null |
-- 586235379
 (select ttt from students3)
              ) 
          and ((1=1))) 
        or ((1<>1)) then VALUES
-- 335635625
(
        subq_0.c3) else VALUES
-- 335635625
(
        subq_0.c3) end
      ) >
-- 446340713
 case when subq_0.c4 LIKE
-- 733053144
 ADDTIME
-- 1242561041
(
        subq_0.c7,
        subq_0.c5) then case when subq_0.c2 AND
-- 31308902
 case when ((1=1)) 
            and (((select ttt from students3)
                   ^
-- 235745791
 subq_0.c6) 
              or (null <=
-- 434248626
 subq_0.c8)) then subq_0.c4 else subq_0.c4 end
           then (select ttt from students3)
         else (select ttt from students3)
         end
       else case when subq_0.c2 AND
-- 31308902
 case when ((1=1)) 
            and (((select ttt from students3)
                   ^
-- 235745791
 subq_0.c6) 
              or (null <=
-- 434248626
 subq_0.c8)) then subq_0.c4 else subq_0.c4 end
           then (select ttt from students3)
         else (select ttt from students3)
         end
       end
    