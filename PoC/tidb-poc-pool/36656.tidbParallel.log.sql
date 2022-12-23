select  
  ref_2.student_id4 as c0, 
  ref_8.student_id2 as c1, 
  72 as c2, 
  ref_2.student_id4 as c3, 
  ref_10.student_id4 as c4, 
  (select student_id2 from students)
     as c5
from 
  students as ref_0
        left join students3 as ref_1
              inner join students3 as ref_2
              on (ref_1.xxxxxxxx XOR
-- 568884679
 ref_1.ttt)
            left join students3 as ref_3
              inner join students as ref_4
                inner join students3 as ref_5
                on (ref_4.student_id *
-- 1463615976
 ref_5.xxxxxxxx)
              on ((1=1))
            on (((1=1)) 
                and (ref_5.xxxxxxxx OR
-- 1628475677
 ref_4.student_id))
          right join (select  
                (select student_id4 from students3)
                   as c0, 
                ref_6.student_id as c1, 
                ref_6.student_id3 as c2, 
                ref_6.student_id2 as c3, 
                ref_6.student_id3 as c4, 
                ref_6.student_id2 as c5, 
                ref_6.student_id as c6, 
                ref_6.student_id2 as c7
              from 
                students as ref_6
              where ref_6.student_id3 >
-- 1427172099
 null) as subq_0
          on ((1<>1))
        on (ref_2.ttt AND
-- 360832068
 ref_2.xxxxxxxx)
      inner join students3 as ref_7
          inner join students as ref_8
          on (ref_8.student_id2 OR
-- 1493270943
 ref_7.xxxxxxxx)
        left join students as ref_9
          left join students3 as ref_10
          on (ref_10.ttt AND
-- 2051399676
 ref_10.ttt)
        on ((1=1))
      on (subq_0.c3 OR
-- 1210850169
 ref_7.ttt)
    inner join (select  
          ref_13.student_id3 as c0, 
          nullif(ref_13.student_id3,
            ref_13.student_id2) as c1
        from 
          students as ref_11
                left join students3 as ref_12
                on (ref_12.ttt ||
-- 171164252
 ref_12.xxxxxxxx)
              left join students as ref_13
              on ((ref_12.xxxxxxxx XOR
-- 2061919738
 ref_13.student_id) 
                  and (ref_11.student_id3 MOD
-- 1400349827
 (select ttt from students3)
                      ))
            right join students3 as ref_14
              right join students as ref_15
                right join students as ref_16
                on (ref_15.student_id ^
-- 216379872
 ref_16.student_id3)
              on (ref_14.ttt AND
-- 571395764
 ref_16.student_id2)
            on (ref_16.student_id3 is NULL)
        where (ref_12.ttt %
-- 2117355617
 ref_13.student_id) 
          and (ref_14.xxxxxxxx %
-- 156067213
 ref_14.ttt)) as subq_1
    on (subq_0.c0 %
-- 1733919236
 ref_7.ttt)
where ref_1.xxxxxxxx <=
-- 698127655
 case when VALUES
-- 40878087
(
        ref_10.xxxxxxxx) is NULL then ref_3.xxxxxxxx else ref_3.xxxxxxxx end
    