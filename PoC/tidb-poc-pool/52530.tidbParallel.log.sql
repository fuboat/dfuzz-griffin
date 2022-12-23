WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    90 as c1, 
    subq_0.c4 as c2, 
    subq_0.c3 as c3, 
    subq_0.c2 as c4, 
    subq_0.c4 as c5, 
    subq_0.c0 as c6, 
    subq_0.c0 as c7, 
    52 as c8, 
    case when subq_0.c2 >=
-- 950390868
 subq_0.c1 then subq_0.c1 else subq_0.c1 end
       as c9, 
    case when (subq_0.c3 <=
-- 705178736
 subq_0.c2) 
        or ((1=1)) then (select ttt from students3)
         else (select ttt from students3)
         end
       as c10
  from 
    (select  
          ref_0.student_id4 as c0, 
          ref_2.xxxxxxxx as c1, 
          (select student_id3 from students)
             as c2, 
          ref_2.student_id4 as c3, 
          ref_3.student_id2 as c4
        from 
          students3 as ref_0
              inner join students3 as ref_1
              on (ref_1.xxxxxxxx is NULL)
            left join students3 as ref_2
              inner join students as ref_3
              on (ref_2.student_id4 = ref_3.student_id )
            on (ref_1.ttt = ref_2.ttt )
        where (ref_2.xxxxxxxx XOR
-- 1647149314
 ref_0.xxxxxxxx) 
          or (ref_2.student_id4 is not NULL)) as subq_0
  where coalesce(coalesce(null,
        (select ttt from students3)
          ),
      case when subq_0.c3 <=
-- 1470503465
 null then null else null end
        ) *
-- 1120048829
 subq_0.c2), 

jennifer_1 AS (select  
    ref_4.ttt as c0, 
    ref_4.ttt as c1, 
    ASCII
-- 1979015720
(
      39) as c2, 
    ref_4.ttt as c3, 
    ref_4.xxxxxxxx as c4, 
    ref_4.student_id4 as c5, 
    case when (ref_4.xxxxxxxx &&
-- 822890675
 ref_4.ttt) 
        and ((1=1)) then case when (EXISTS (
            select  
                ref_4.xxxxxxxx as c0, 
                54 as c1, 
                ref_5.xxxxxxxx as c2
              from 
                students3 as ref_5
              where (ref_4.student_id4 is not NULL) 
                or (ref_4.ttt <=
-- 1494613810
 ref_5.xxxxxxxx))) 
          or (ref_4.ttt AND
-- 1781999754
 ref_4.ttt) then case when (1<>1) then ref_4.ttt else ref_4.ttt end
           else case when (1<>1) then ref_4.ttt else ref_4.ttt end
           end
         else case when (EXISTS (
            select  
                ref_4.xxxxxxxx as c0, 
                54 as c1, 
                ref_5.xxxxxxxx as c2
              from 
                students3 as ref_5
              where (ref_4.student_id4 is not NULL) 
                or (ref_4.ttt <=
-- 1494613810
 ref_5.xxxxxxxx))) 
          or (ref_4.ttt AND
-- 1781999754
 ref_4.ttt) then case when (1<>1) then ref_4.ttt else ref_4.ttt end
           else case when (1<>1) then ref_4.ttt else ref_4.ttt end
           end
         end
       as c6, 
    ref_4.xxxxxxxx as c7, 
    ref_4.ttt as c8, 
    ref_4.student_id4 as c9, 
    ref_4.student_id4 as c10
  from 
    students3 as ref_4
  where (1=1)), 

jennifer_2 AS (select  
    ref_9.student_id as c0, 
    ref_9.student_id2 as c1, 
    subq_1.c5 as c2, 
    subq_1.c0 as c3, 
    3 as c4, 
    ref_9.student_id as c5, 
    subq_1.c3 as c6, 
    nullif(greatest
-- 1325366596
(
        case when ref_9.student_id3 is not NULL then (select xxxxxxxx from students3)
             else (select xxxxxxxx from students3)
             end
          ,
        null),
      subq_1.c3) as c7, 
    case when subq_1.c1 is not NULL then 4 else 4 end
       as c8, 
    ref_9.student_id3 as c9, 
    31 as c10, 
    ref_9.student_id as c11, 
    ref_9.student_id3 as c12, 
    subq_1.c2 as c13, 
    case when subq_1.c3 is not NULL then ref_9.student_id3 else ref_9.student_id3 end
       as c14, 
    coalesce(ref_9.student_id3,
      ref_9.student_id3) as c15, 
    ref_9.student_id3 as c16, 
    subq_1.c0 as c17, 
    subq_1.c4 as c18, 
    case when ref_9.student_id <=
-- 396473730
 subq_1.c5 then subq_1.c1 else subq_1.c1 end
       as c19, 
    subq_1.c0 as c20
  from 
    (select  
            ref_8.student_id4 as c0, 
            ref_6.student_id2 as c1, 
            ref_6.student_id2 as c2, 
            ref_8.ttt as c3, 
            ref_8.student_id4 as c4, 
            ref_8.ttt as c5
          from 
            students as ref_6
              right join students as ref_7
                left join students3 as ref_8
                on ((ref_8.student_id4 %
-- 1911759956
 ref_8.xxxxxxxx) 
                    or (ref_8.xxxxxxxx <=
-- 188213258
 ref_8.ttt))
              on (ref_8.ttt LIKE
-- 31308902
 null)
          where (1<>1)) as subq_1
      right join students as ref_9
      on ((1<>1))
  where subq_1.c5 is NULL), 

jennifer_3 AS (select  
    coalesce((select student_id from students)
        ,
      ref_23.student_id4) as c0, 
    ref_10.ttt as c1
  from 
    students3 as ref_10
        inner join students as ref_11
            right join students as ref_12
            on (ref_11.student_id2 = ref_12.student_id )
          left join students3 as ref_13
            inner join students3 as ref_14
              inner join students as ref_15
              on (((((1=1)) 
                      and (ref_15.student_id2 &&
-- 1194953865
 ref_14.ttt)) 
                    or (ref_14.ttt =
-- 1057467587
 null)) 
                  or ((1=1)))
            on ((select ttt from students3)
                   is not NULL)
          on (ref_12.student_id2 is NULL)
        on (ref_13.student_id4 XOR
-- 2137100237
 ref_11.student_id3)
      inner join students as ref_16
              inner join students3 as ref_17
              on (ref_17.ttt <=
-- 1494613810
 ref_17.xxxxxxxx)
            inner join students3 as ref_18
            on ((ref_17.ttt >
-- 780821396
 ref_17.ttt) 
                and (EXISTS (
                  select  
                      ref_18.xxxxxxxx as c0, 
                      63 as c1, 
                      ref_16.student_id3 as c2, 
                      ref_16.student_id3 as c3, 
                      ref_19.student_id4 as c4, 
                      ref_17.student_id4 as c5, 
                      (select ttt from students3)
                         as c6
                    from 
                      students3 as ref_19
                    where (ref_18.student_id4 ^
-- 864101839
 ref_18.student_id4) 
                      and (EXISTS (
                        select  
                            ref_19.xxxxxxxx as c0, 
                            ref_16.student_id2 as c1, 
                            ref_18.ttt as c2
                          from 
                            students as ref_20
                          where (select ttt from students3)
                               is NULL)))))
          inner join (select  
                ref_21.student_id3 as c0, 
                ref_21.student_id as c1, 
                ref_21.student_id as c2, 
                ref_21.student_id3 as c3, 
                ref_21.student_id3 as c4, 
                ref_21.student_id as c5, 
                ref_21.student_id3 as c6, 
                ref_21.student_id3 as c7, 
                ref_21.student_id2 as c8, 
                29 as c9, 
                ref_21.student_id as c10
              from 
                students as ref_21
              where ((select ttt from students3)
                     !=
-- 1804289383
 (select ttt from students3)
                    ) 
                and ((select ttt from students3)
                     ||
-- 257675105
 (select xxxxxxxx from students3)
                    )) as subq_2
          on (ref_17.ttt *
-- 1120048829
 ref_16.student_id)
        left join students as ref_22
              inner join students3 as ref_23
              on (ref_23.xxxxxxxx MOD
-- 1586903190
 ref_23.ttt)
            inner join students as ref_24
            on (ref_23.xxxxxxxx MOD
-- 1184214677
 56)
          right join students as ref_25
          on (ref_23.xxxxxxxx is not NULL)
        on (ref_23.ttt &
-- 1374344043
 null)
      on (subq_2.c5 is not NULL)
  where case when subq_2.c2 <=
-- 705178736
 ref_11.student_id2 then ref_13.student_id4 else ref_13.student_id4 end
       &
-- 1474612399
 (select xxxxxxxx from students3)
      )
select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    subq_3.c0 as c2, 
    subq_3.c0 as c3, 
    subq_3.c0 as c4
  from 
    (select  
          ref_26.c1 as c0
        from 
          jennifer_2 as ref_26
        where (ref_26.c2 XOR
-- 104152274
 ref_26.c6) 
          or ((select xxxxxxxx from students3)
               <
-- 933110197
 ref_26.c9)) as subq_3
  where subq_3.c0 LIKE
-- 1498617647
 VALUES
-- 1001271361
(
      subq_3.c0)
