select  
  case when ref_6.xxxxxxxx MOD
-- 2002495425
 coalesce(ref_6.ttt,
        (select ttt from students3)
          ) then case when ((select ttt from students3)
             !=
-- 1804289383
 ref_7.ttt) 
        or (ref_2.ttt >=
-- 452867621
 ref_7.ttt) then case when ref_1.student_id2 ^
-- 864101839
 ref_6.xxxxxxxx then ref_1.student_id3 else ref_1.student_id3 end
         else case when ref_1.student_id2 ^
-- 864101839
 ref_6.xxxxxxxx then ref_1.student_id3 else ref_1.student_id3 end
         end
       else case when ((select ttt from students3)
             !=
-- 1804289383
 ref_7.ttt) 
        or (ref_2.ttt >=
-- 452867621
 ref_7.ttt) then case when ref_1.student_id2 ^
-- 864101839
 ref_6.xxxxxxxx then ref_1.student_id3 else ref_1.student_id3 end
         else case when ref_1.student_id2 ^
-- 864101839
 ref_6.xxxxxxxx then ref_1.student_id3 else ref_1.student_id3 end
         end
       end
     as c0, 
  60 as c1, 
  ref_7.xxxxxxxx as c2, 
  ref_8.student_id3 as c3, 
  ref_1.student_id as c4
from 
  students as ref_0
              inner join students as ref_1
              on (ref_1.student_id2 >
-- 2114937732
 null)
            left join students3 as ref_2
            on ((ref_2.ttt *
-- 515530019
 ref_0.student_id) 
                and (ref_2.xxxxxxxx <
-- 502278611
 ref_2.xxxxxxxx))
          right join students as ref_3
            left join students as ref_4
            on ((1<>1))
          on (((((EXISTS (
                      select  
                          ref_0.student_id2 as c0, 
                          ref_2.xxxxxxxx as c1
                        from 
                          students3 as ref_5
                        where (1<>1))) 
                    and ((1<>1))) 
                  and (null <
-- 968338082
 ref_2.ttt)) 
                and (ref_2.ttt <=
-- 87755422
 ref_3.student_id)) 
              or (ref_1.student_id2 <
-- 1012502954
 ref_2.xxxxxxxx))
        right join students3 as ref_6
          right join students3 as ref_7
          on ((select ttt from students3)
                 <>
-- 2058657199
 ref_7.xxxxxxxx)
        on ((select xxxxxxxx from students3)
               /
-- 1784639529
 ref_2.ttt)
      inner join students as ref_8
      on (ref_6.ttt AND
-- 739273303
 null)
    right join (select  
          ref_9.student_id3 as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id3 as c2, 
          ref_9.student_id as c3, 
          ref_9.student_id2 as c4, 
          ref_9.student_id3 as c5
        from 
          students as ref_9
        where ((select xxxxxxxx from students3)
               *
-- 8936987
 null) 
          or ((null AND
-- 1775473788
 ref_9.student_id2) 
            or ((((select student_id from students)
                     <
-- 601385644
 ref_9.student_id2) 
                or (null ||
-- 927376882
 ref_9.student_id)) 
              or (((EXISTS (
                    select  
                        ref_10.student_id3 as c0, 
                        ref_10.student_id as c1
                      from 
                        students as ref_10
                      where ref_9.student_id2 XOR
-- 2137100237
 (select xxxxxxxx from students3)
                          )) 
                  and ((1<>1))) 
                or (EXISTS (
                  select  
                      ref_9.student_id as c0, 
                      ref_9.student_id as c1, 
                      ref_11.xxxxxxxx as c2, 
                      ref_11.xxxxxxxx as c3, 
                      ref_11.xxxxxxxx as c4, 
                      (select student_id4 from students3)
                         as c5, 
                      ref_11.xxxxxxxx as c6
                    from 
                      students3 as ref_11
                    where EXISTS (
                      select  
                          ref_12.student_id2 as c0, 
                          64 as c1
                        from 
                          students as ref_12
                        where (1<>1)))))))) as subq_0
    on (ref_1.student_id = subq_0.c0 )
where (coalesce(null,
      ref_2.ttt) <=
-- 1369321801
 ref_6.xxxxxxxx) 
  or (((ref_6.ttt >
-- 1414647625
 VALUES
-- 1189852888
(
          ref_6.ttt)) 
      or ((1<>1))) 
    or (ref_2.ttt ||
-- 395279207
 ref_2.ttt))