select  
  ref_7.student_id4 as c0, 
  ref_3.student_id3 as c1, 
  ref_9.student_id2 as c2, 
  ref_10.student_id3 as c3, 
  atan
-- 479615166
(
    ref_5.xxxxxxxx,
    ref_9.student_id2) as c4, 
  (select student_id2 from students)
     as c5
from 
  students3 as ref_0
    inner join students3 as ref_1
        right join students as ref_2
            left join students as ref_3
            on (((1=1)) 
                and (ref_3.student_id !=
-- 35005211
 (select xxxxxxxx from students3)
                    ))
          left join students3 as ref_4
            right join students3 as ref_5
            on (ref_4.xxxxxxxx = ref_5.xxxxxxxx )
          on (ref_5.ttt /
-- 653468858
 ref_4.xxxxxxxx)
        on (ref_5.xxxxxxxx /
-- 1432114613
 ref_4.ttt)
      right join students3 as ref_6
          right join students3 as ref_7
            inner join students3 as ref_8
                right join students as ref_9
                on (ref_8.student_id4 = ref_9.student_id )
              right join students as ref_10
              on ((1=1))
            on (ref_7.xxxxxxxx &&
-- 160051528
 ref_8.xxxxxxxx)
          on (ref_6.ttt = ref_7.ttt )
        left join (select  
              ref_11.ttt as c0
            from 
              students3 as ref_11
            where ref_11.ttt is not NULL) as subq_0
        on (ref_9.student_id is not NULL)
      on (ref_8.student_id4 AND
-- 31308902
 null)
    on (ref_9.student_id2 is NULL)
where case when VALUES
-- 1942739003
(
        ref_4.xxxxxxxx) AND
-- 1974806403
 WEEKOFYEAR
-- 466715638
(
        ref_9.student_id3) then case when ref_9.student_id MOD
-- 1276673168
 case when ref_2.student_id3 ^
-- 1204462951
 subq_0.c0 then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
       else case when ref_9.student_id MOD
-- 1276673168
 case when ref_2.student_id3 ^
-- 1204462951
 subq_0.c0 then (select student_id4 from students3)
             else (select student_id4 from students3)
             end
           then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
       end
     *
-- 8936987
 ref_5.student_id4