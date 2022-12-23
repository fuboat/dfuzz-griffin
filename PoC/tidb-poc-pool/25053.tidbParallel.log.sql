WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_4.xxxxxxxx as c1
        from 
          students3 as ref_0
                right join students3 as ref_1
                on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
              inner join students as ref_2
                inner join students3 as ref_3
                on (ref_2.student_id &
-- 1939309556
 ref_3.ttt)
              on ((select student_id from students)
                     is not NULL)
            right join students3 as ref_4
              right join students3 as ref_5
                inner join students3 as ref_6
                on (ref_5.xxxxxxxx is not NULL)
              on (ref_5.ttt ||
-- 68822516
 (select ttt from students3)
                    )
            on ((1<>1))
        where (EXISTS (
            select  
                ref_5.xxxxxxxx as c0, 
                ref_7.student_id3 as c1
              from 
                students as ref_7
                  right join students3 as ref_8
                  on ((select ttt from students3)
                         ||
-- 808697565
 ref_2.student_id2)
              where ref_6.ttt &&
-- 1904800816
 ref_4.ttt)) 
          or (ref_6.xxxxxxxx &&
-- 237123558
 ref_5.xxxxxxxx)) as subq_0
  where ((subq_0.c1 <
-- 125499895
 subq_0.c0) 
      and (EXISTS (
        select  
            11 as c0, 
            ref_10.xxxxxxxx as c1, 
            ref_9.student_id4 as c2, 
            ref_11.student_id3 as c3, 
            ref_9.ttt as c4, 
            42 as c5, 
            ref_9.xxxxxxxx as c6, 
            ref_9.xxxxxxxx as c7, 
            subq_0.c1 as c8
          from 
            students3 as ref_9
                inner join students3 as ref_10
                on ((1<>1))
              inner join students as ref_11
              on (ref_9.xxxxxxxx <=
-- 2067598095
 subq_0.c1)
          where (ref_10.ttt %
-- 2093428923
 ref_10.xxxxxxxx) 
            or ((1=1))))) 
    and (EXISTS (
      select  
          subq_0.c0 as c0, 
          subq_0.c1 as c1, 
          subq_0.c0 as c2, 
          subq_0.c0 as c3, 
          subq_0.c0 as c4, 
          ref_12.student_id3 as c5
        from 
          students as ref_12
        where subq_0.c1 *
-- 1769130908
 case when EXISTS (
              select  
                  ref_13.ttt as c0, 
                  ref_12.student_id as c1, 
                  ref_13.student_id4 as c2, 
                  ref_12.student_id3 as c3, 
                  subq_0.c0 as c4, 
                  ref_12.student_id3 as c5
                from 
                  students3 as ref_13
                where (ref_12.student_id2 =
-- 1299302580
 ref_12.student_id3) 
                  and (((1<>1)) 
                    and ((1<>1)))) then null else null end
            ))), 

jennifer_1 AS (select  
    greatest
-- 37776266
(
      ref_20.xxxxxxxx,
      subq_1.c1) as c0, 
    ref_23.student_id2 as c1
  from 
    (select  
                ref_15.student_id as c0, 
                ref_14.ttt as c1
              from 
                students3 as ref_14
                  right join students as ref_15
                  on ((ref_14.xxxxxxxx is not NULL) 
                      and (ref_14.student_id4 OR
-- 380046549
 (select xxxxxxxx from students3)
                          ))
              where 7 &
-- 1755644008
 ref_14.xxxxxxxx) as subq_1
          right join students as ref_16
          on (subq_1.c0 = ref_16.student_id )
        left join students as ref_17
          inner join students as ref_18
              right join students as ref_19
              on ((ref_18.student_id3 <=
-- 1485039129
 ref_18.student_id) 
                  or (((1<>1)) 
                    and (null &&
-- 1744893147
 (select ttt from students3)
                        )))
            inner join students3 as ref_20
                right join students as ref_21
                on (ref_20.student_id4 = ref_21.student_id )
              inner join students as ref_22
              on (ref_20.ttt OR
-- 1456764098
 ref_22.student_id2)
            on (ref_19.student_id3 = ref_21.student_id )
          on (((ref_20.xxxxxxxx MOD
-- 2111866225
 ref_20.xxxxxxxx) 
                or ((1<>1))) 
              or (ref_20.ttt >
-- 865640296
 ref_20.ttt))
        on (ref_16.student_id2 = ref_17.student_id )
      inner join students as ref_23
      on (ref_18.student_id3 = ref_23.student_id )
  where ref_21.student_id2 is NULL), 

jennifer_2 AS (select  
    ref_24.ttt as c0, 
    ref_24.ttt as c1, 
    ref_24.student_id4 as c2, 
    ref_24.student_id4 as c3, 
    ref_24.ttt as c4, 
    ref_24.xxxxxxxx as c5, 
    YEARWEEK
-- 465236214
(
      ref_24.ttt,
      ref_24.xxxxxxxx) as c6, 
    ASCII
-- 701956813
(
      ref_24.xxxxxxxx) as c7, 
    ref_24.xxxxxxxx as c8
  from 
    students3 as ref_24
  where ((EXISTS (
        select  
            ref_24.xxxxxxxx as c0, 
            ref_24.xxxxxxxx as c1, 
            ref_24.ttt as c2, 
            ref_24.ttt as c3, 
            ref_24.ttt as c4, 
            ref_24.xxxxxxxx as c5, 
            ref_25.ttt as c6, 
            ref_24.student_id4 as c7, 
            ref_25.xxxxxxxx as c8, 
            ref_25.student_id4 as c9, 
            ref_25.ttt as c10, 
            ref_25.student_id4 as c11, 
            ref_24.student_id4 as c12, 
            ref_25.student_id4 as c13
          from 
            students3 as ref_25
          where ref_25.ttt %
-- 2093428923
 ref_24.xxxxxxxx)) 
      and ((1<>1))) 
    or (null *
-- 535855657
 ref_24.student_id4))
select  
    ref_34.c0 as c0, 
    ref_27.xxxxxxxx as c1, 
    (select student_id3 from students)
       as c2, 
    (select ttt from students3)
       as c3, 
    ref_32.student_id3 as c4, 
    ref_43.c0 as c5, 
    ref_40.xxxxxxxx as c6, 
    55 as c7, 
    ref_47.student_id2 as c8, 
    ref_44.c0 as c9, 
    ref_37.c6 as c10, 
    ref_45.ttt as c11, 
    ref_46.c0 as c12, 
    ref_50.student_id3 as c13, 
    ref_42.c0 as c14, 
    FROM_DAYS
-- 1058322285
(
      ref_31.student_id2) as c15, 
    ref_46.c0 as c16, 
    ref_36.c4 as c17, 
    ref_41.c3 as c18
  from 
    students as ref_26
        right join students3 as ref_27
              inner join jennifer_1 as ref_28
              on ((((ref_28.c0 ^
-- 1571667694
 ref_27.ttt) 
                      or (ref_27.xxxxxxxx AND
-- 307294213
 ref_27.xxxxxxxx)) 
                    or (EXISTS (
                      select  
                          ref_28.c0 as c0, 
                          ref_27.ttt as c1, 
                          ref_28.c1 as c2, 
                          (select student_id3 from students)
                             as c3
                        from 
                          jennifer_1 as ref_29
                        where EXISTS (
                          select  
                              4 as c0, 
                              ref_28.c0 as c1, 
                              54 as c2, 
                              ref_27.xxxxxxxx as c3, 
                              ref_30.student_id2 as c4
                            from 
                              students as ref_30
                            where null &&
-- 237123558
 ref_27.xxxxxxxx)))) 
                  or (ref_27.xxxxxxxx MOD
-- 2111866225
 ref_27.xxxxxxxx))
            inner join students as ref_31
              inner join students as ref_32
                inner join jennifer_1 as ref_33
                on (ref_32.student_id2 = ref_33.c1 )
              on (((((select xxxxxxxx from students3)
                           /
-- 1197882164
 ref_33.c0) 
                      and (null >=
-- 734673185
 ref_32.student_id2)) 
                    and (null AND
-- 795959058
 ref_33.c0)) 
                  and (ref_31.student_id2 AND
-- 1343300599
 ref_31.student_id))
            on (null &&
-- 1904800816
 ref_27.ttt)
          left join jennifer_0 as ref_34
                left join students3 as ref_35
                on (ref_34.c0 >
-- 1724694082
 ref_35.xxxxxxxx)
              inner join jennifer_2 as ref_36
                left join jennifer_2 as ref_37
                on (ref_37.c1 is not NULL)
              on (ref_36.c3 is NULL)
            right join students3 as ref_38
                inner join students as ref_39
                on ((1<>1))
              inner join students3 as ref_40
              on (ref_38.xxxxxxxx |
-- 1561397607
 ref_38.ttt)
            on ((1=1))
          on (ref_34.c0 is not NULL)
        on (ref_28.c0 *
-- 535855657
 ref_37.c3)
      left join jennifer_2 as ref_41
                left join jennifer_1 as ref_42
                on (ref_42.c1 &
-- 1755644008
 ref_41.c5)
              inner join jennifer_1 as ref_43
              on (ref_42.c0 = ref_43.c0 )
            left join jennifer_1 as ref_44
            on ((1<>1))
          inner join students3 as ref_45
              right join jennifer_0 as ref_46
                right join students as ref_47
                on ((1<>1))
              on (ref_47.student_id3 LIKE
-- 1316819339
 ref_45.student_id4)
            inner join students3 as ref_48
            on (ref_45.xxxxxxxx = ref_48.xxxxxxxx )
          on (ref_42.c0 is NULL)
        right join jennifer_2 as ref_49
            inner join students as ref_50
            on ((ref_49.c3 LIKE
-- 1316819339
 ref_50.student_id) 
                or ((ref_49.c4 %
-- 2093428923
 ref_49.c5) 
                  and ((ref_50.student_id3 is not NULL) 
                    and (ref_50.student_id3 &
-- 1939309556
 ref_49.c0))))
          inner join (select  
                ref_51.student_id2 as c0, 
                ref_51.student_id3 as c1, 
                ref_51.student_id3 as c2, 
                ref_51.student_id3 as c3, 
                ref_51.student_id3 as c4, 
                ref_51.student_id3 as c5, 
                ref_51.student_id2 as c6, 
                ref_51.student_id2 as c7, 
                ref_51.student_id2 as c8
              from 
                students as ref_51
              where (select ttt from students3)
                   ||
-- 808697565
 ref_51.student_id3) as subq_2
          on ((ref_49.c4 %
-- 1730888980
 subq_2.c0) 
              or (ref_49.c7 !=
-- 1221098605
 ref_50.student_id3))
        on (ref_48.xxxxxxxx =
-- 2058375451
 ref_49.c5)
      on ((select xxxxxxxx from students3)
             OR
-- 322232273
 ref_32.student_id)
  where case when ref_44.c0 LIKE
-- 1646400734
 VALUES
-- 1960985290
(
          ref_46.c0) then null else null end
       *
-- 1408492692
 ref_42.c1
