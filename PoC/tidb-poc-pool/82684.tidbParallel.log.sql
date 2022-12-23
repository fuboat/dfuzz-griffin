select  
  ref_19.student_id as c0, 
  case when 6 <=
-- 1959367596
 ref_10.ttt then ref_18.ttt else ref_18.ttt end
     as c1, 
  ref_12.student_id as c2, 
  ref_14.student_id3 as c3, 
  ref_4.student_id3 as c4, 
  ref_4.student_id as c5, 
  ref_1.student_id2 as c6, 
  ref_8.student_id2 as c7, 
  ref_16.student_id as c8, 
  ref_13.student_id4 as c9, 
  ref_15.student_id3 as c10, 
  ref_9.student_id4 as c11, 
  ref_15.student_id3 as c12, 
  nullif(ref_4.student_id,
    53) as c13, 
  ref_5.student_id4 as c14, 
  ref_17.student_id as c15
from 
  (select  
          (select student_id3 from students)
             as c0
        from 
          students as ref_0
        where (select xxxxxxxx from students3)
             %
-- 1395668112
 (select ttt from students3)
            ) as subq_0
    inner join students as ref_1
              left join students3 as ref_2
              on (ref_2.ttt %
-- 2093428923
 ref_2.ttt)
            left join students3 as ref_3
            on (ref_2.ttt AND
-- 1070196444
 ref_2.xxxxxxxx)
          inner join students as ref_4
            inner join students3 as ref_5
              right join students3 as ref_6
              on (ref_5.ttt = ref_6.ttt )
            on ((select xxxxxxxx from students3)
                   %
-- 1395668112
 ref_5.ttt)
          on (ref_2.student_id4 = ref_4.student_id )
        inner join students as ref_7
            inner join students as ref_8
            on ((((select xxxxxxxx from students3)
                       |
-- 1007378125
 ref_8.student_id) 
                  and (ref_8.student_id2 =
-- 600819363
 ref_8.student_id)) 
                or ((1<>1)))
          left join students3 as ref_9
          on (ref_8.student_id3 = ref_9.student_id4 )
        on (ref_4.student_id >
-- 4775113
 ref_6.ttt)
      inner join students3 as ref_10
              inner join students as ref_11
                inner join students as ref_12
                on (null ^
-- 434614255
 null)
              on ((1<>1))
            right join students3 as ref_13
                inner join students as ref_14
                on (null MOD
-- 1368676368
 ref_13.xxxxxxxx)
              inner join students as ref_15
              on (ref_14.student_id3 = ref_15.student_id )
            on ((ref_13.xxxxxxxx XOR
-- 791018654
 ref_14.student_id2) 
                and ((1=1)))
          inner join students as ref_16
          on ((ref_12.student_id is NULL) 
              or (ref_10.xxxxxxxx =
-- 888906197
 ref_13.ttt))
        left join students as ref_17
            inner join students3 as ref_18
            on ((1=1))
          left join students as ref_19
          on (((ref_18.ttt %
-- 1021918746
 (select student_id from students)
                    ) 
                or ((((1=1)) 
                    and (((1<>1)) 
                      and (ref_17.student_id3 is NULL))) 
                  or (((select xxxxxxxx from students3)
                         %
-- 1395668112
 ref_18.ttt) 
                    or (ref_18.xxxxxxxx MOD
-- 1368676368
 ref_18.xxxxxxxx)))) 
              or (ref_18.ttt XOR
-- 90403228
 ref_18.ttt))
        on (ref_13.xxxxxxxx is NULL)
      on (ref_5.student_id4 = ref_14.student_id )
    on ((ref_13.xxxxxxxx =
-- 130901632
 ref_4.student_id3) 
        or (ref_15.student_id !=
-- 373347640
 ref_1.student_id3))
where VALUES
-- 529106038
(
    ref_10.xxxxxxxx) >
-- 1503075218
 ref_9.ttt